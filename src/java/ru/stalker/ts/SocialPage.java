package ru.stalker.ts;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BlurMaskFilter;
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
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.text.Editable;
import android.text.InputFilter;
import android.text.SpannableStringBuilder;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.text.style.ForegroundColorSpan;
import android.text.style.StyleSpan;
import android.util.LruCache;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.animation.DecelerateInterpolator;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FilenameFilter;
import java.io.InputStream;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Collection;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.function.Consumer;
import java.util.function.IntConsumer;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import ru.stalker.ts.AvatarForge;
import ru.stalker.ts.DownloadService;
import ru.stalker.ts.FallenWall;
import ru.stalker.ts.GoogleAuth;
import ru.stalker.ts.HubViews;
import ru.stalker.ts.Legends;
import ru.stalker.ts.LiveArt;
import ru.stalker.ts.LivePage;
import ru.stalker.ts.ModsPage;
import ru.stalker.ts.MpHq;
import ru.stalker.ts.ShopApi;
import ru.stalker.ts.ShopPage;
import ru.stalker.ts.SocialArt;
import ru.stalker.ts.SocialPage;
import ru.stalker.ts.SocialViews;
import ru.stalker.ts.WarPage;

/* loaded from: classes2.dex */
final class SocialPage {
    private static final int CHAT_PAGE = 40;
    private static final String COOP_BETA = "Бета-тест: возможны ошибки и обрывы. Чтобы быстрее их находить, во время отряда журнал связи и игры (без личных данных) уходит разработчикам.";
    private static final int SHOWCASE_MAX = 5;
    static final int TAB_CLANS = 4;
    static final int TAB_CONTRACTS = 6;
    static final int TAB_COOP = 7;
    static final int TAB_DOSSIER = 1;
    static final int TAB_FRIENDS = 3;
    static final int TAB_GIFTS = 5;
    static final int TAB_TOP = 2;
    static final int TAB_ZONE = 0;
    private static boolean hubClanMode;
    private static volatile JSONObject meShared;
    private boolean afterRestore;
    private JSONArray airData;
    private boolean airMine;
    private int airScroll;
    private int badgeClan;
    private int badgeContracts;
    private int badgeFriends;
    private int badgeGifts;
    private long chatFirst;
    private long chatLast;
    private LinearLayout chatList;
    private boolean chatMore;
    private TextView chatOnline;
    private LinearLayout chatPinBar;
    private JSONArray chatPinned;
    private String chatRole;
    private ScrollView chatScroll;
    private String chatTop;
    private int clanSeg;
    private int clanTab;
    private String clanTabId;
    private JSONObject conData;
    private final FrameLayout content;
    private boolean coopAutoStart;
    private boolean coopOpen;
    private long coopProbeAt;
    private String coopProbeRelay;
    private final Context ctx;
    private Runnable current;
    private long dmLast;
    private LinearLayout dmList;
    private String dmPeer;
    private ScrollView dmScroll;
    private String dossierClanLeader;
    private String dossierProfile;
    private int edColor;
    private int edEmblem;
    private TextView emClock;
    private JSONObject emData;
    private long facAt;
    private JSONObject facData;
    private JSONArray feedData;
    private JSONArray friendFound;
    private int friendSeg;
    private JSONArray friendSuggest;
    private ShopPage.GiftItem giftItem;
    private int giftKind;
    private JSONObject giftTo;
    private boolean giftsSent;
    private JSONObject google;
    private LinearLayout googleBox;
    private boolean googleOn;
    private JSONObject guideData;
    private int guideSel;
    private final Host host;
    private JSONObject hubCon;
    private HubViews.HubMap hubMap;
    private boolean iconsLoaded;
    private String lastCoop;
    private final FrameLayout layer;
    private JSONObject leagueData;
    private JSONObject legendsData;
    private LivePage live;
    private int liveAlert;
    private JSONObject me;
    private boolean meLoaded;
    private boolean mpAsk;
    private long mpAt;
    private JSONObject mpHq;
    private boolean openLegends;
    private boolean openLiveOnShow;
    private int payAmount;
    private String payTo;
    private JSONArray photoData;
    private boolean photoMine;
    private JSONObject prizeData;
    private final FrameLayout root;
    private JSONObject seasonData;
    private JSONObject seasonsHist;
    private int seasonsIdx;
    private int seq;
    private int shareAmount;
    private long slAt;
    private final HubViews.TabBar tabs;
    private JSONObject terrData;
    private LinearLayout tgBox;
    private JSONObject tgLink;
    private int tgWatch;
    private final TextView toast;
    private final SocialViews.TopBar top;
    private FrameLayout topBody;
    private int topIdx;
    private LinearLayout topMine;
    private TextView topMineP;
    private TextView topMineV;
    private TextView topMineW;
    private int topSeq;
    private TextView topTitle;
    private boolean visible;
    private HubViews.HubMap warMap;
    private WarPage warPage;
    private String warSel;
    private JSONObject warsData;
    private JSONObject zone;
    private int zoneChip;
    private String zoneLevel;
    private HubViews.HubMap zoneMap;
    private String zoneMapGame;
    private String zonePopKey;
    private float zonePopX;
    private float zonePopY;
    private static final int SIDE_W = 250;
    private static final int[] COIN_PRESETS = {25, 50, 100, SIDE_W, 500, 1000};
    private static final Object HUB_TAG = new Object();
    private static final String[][] AIR_ICONS = {new String[]{"kill", "sc_st_mutant"}, new String[]{"story", "sc_st_quest"}, new String[]{"clan_new", "sc_flag"}, new String[]{"territory", "sc_st_terr"}, new String[]{"war", "sc_st_war"}, new String[]{"war_won", "sc_st_war"}, new String[]{"contract", "sc_st_quest"}, new String[]{"gift", "sc_crate"}, new String[]{"friend", "sc_st_respect"}, new String[]{"clan_join", "sc_flag"}, new String[]{"streak", "sc_st_ration"}, new String[]{"mp_win", "sc_st_war"}, new String[]{"mp_streak", "sc_st_war"}, new String[]{"mp_rank", "sc_st_war"}};
    private static final SimpleDateFormat HHMM = new SimpleDateFormat("HH:mm", Locale.ROOT);
    private static final String[][] ROOMS = {new String[]{"common", "Общая комната", "sc_room_common"}, new String[]{"radio", "Радиорубка", "sc_room_radio"}, new String[]{"armory", "Оружейная", "sc_room_armory"}, new String[]{"medbay", "Медпункт", "sc_room_medbay"}, new String[]{"workshop", "Мастерская", "sc_room_workshop"}};
    private static final String[][] ZONE_GAMES = {new String[]{null, "Все"}, new String[]{"cop", "Зов"}, new String[]{"soc", "Тень"}, new String[]{"cs", "Небо"}, new String[]{"anomaly", "Anomaly"}, new String[]{"ns", "Солянка"}, new String[]{"ts", "True Stalker"}};
    private static final Object ZONE_TAG = new Object();
    private static final String[][] TOPS = {new String[]{"xp", "Опыт", "xp"}, new String[]{"ks", "Сталкеры", "kill"}, new String[]{"km", "Мутанты", "mutant"}, new String[]{"ar", "Артефакты", "art"}, new String[]{"q", "Задания", "quest"}, new String[]{"dist", "Километры", "dist"}, new String[]{"time", "Часы в Зоне", "time"}, new String[]{"money", "Заработано", "money"}, new String[]{"vodka", "Водка", "vodka"}, new String[]{"shots", "Выстрелы", "shot"}, new String[]{"respect", "Уважение", "respect"}, new String[]{"clans", "Кланы", ""}};
    private static final int[] CHAT_NICKS = {-1525654, -7351926, -8403736, -1533313, -3562520, -1517185, -8396599};
    private final ExecutorService io = Executors.newFixedThreadPool(2);
    private final Handler ui = new Handler(Looper.getMainLooper());
    private int tab = 0;
    private long balance = -1;
    private final ArrayList<Runnable> stack = new ArrayList<>();
    private final Map<String, Bitmap> icons = new HashMap();
    private final Map<String, String> itemNames = new HashMap();
    private int giftQty = 1;
    private int coinAmount = 100;
    private String giftMsg = "";
    private final Runnable refresh = new Runnable() { // from class: ru.stalker.ts.SocialPage.2
        @Override // java.lang.Runnable
        public void run() {
            if (SocialPage.this.visible) {
                SocialPage.this.loadMe(true);
                if ((SocialPage.this.current == SocialPage.this.zoneScreen || SocialPage.this.current == SocialPage.this.hubScreen) && SocialPage.this.layer.getVisibility() != 0) {
                    SocialPage.this.loadZone(true);
                    if (SocialPage.this.current == SocialPage.this.hubScreen) {
                        SocialPage.this.loadAir();
                    }
                }
                SocialPage.this.ui.postDelayed(this, 25000L);
            }
        }
    };
    private final Runnable tgCheck = new AnonymousClass3();
    private final Runnable dmPoll = new AnonymousClass4();
    private final Runnable hubScreen = new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda322
        @Override // java.lang.Runnable
        public final void run() {
            SocialPage.this.buildHub();
        }
    };
    private final Runnable zoneScreen = new SocialPage$$ExternalSyntheticLambda257(this);
    private final Runnable photoScreen = new SocialPage$$ExternalSyntheticLambda108(this);
    private final LruCache<String, Bitmap> photoCache = new LruCache<String, Bitmap>(25165824) { // from class: ru.stalker.ts.SocialPage.11
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.util.LruCache
        public int sizeOf(String str, Bitmap bitmap) {
            return bitmap.getByteCount();
        }
    };
    private final Runnable seasonScreen = new SocialPage$$ExternalSyntheticLambda99(this);
    private final Runnable leagueScreen = new SocialPage$$ExternalSyntheticLambda326(this);
    private final Runnable guideScreen = new SocialPage$$ExternalSyntheticLambda80(this);
    private final Runnable legendsScreen = new SocialPage$$ExternalSyntheticLambda103(this);
    private final Runnable fallenScreen = new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda327
        @Override // java.lang.Runnable
        public final void run() {
            SocialPage.this.m11079lambda$new$144$rustalkertsSocialPage();
        }
    };
    private int liveReturnDepth = -1;
    private final Runnable prizeScreen = new SocialPage$$ExternalSyntheticLambda276(this);
    private final HashSet<String> prizeSeen = new HashSet<>();
    private final Runnable warScreen = new SocialPage$$ExternalSyntheticLambda328(this);
    private final Runnable emissionScreen = new SocialPage$$ExternalSyntheticLambda110(this);
    private final Runnable emTick = new Runnable() { // from class: ru.stalker.ts.SocialPage.18
        @Override // java.lang.Runnable
        public void run() {
            if (SocialPage.this.current != SocialPage.this.emissionScreen || SocialPage.this.emClock == null || SocialPage.this.emData == null || !SocialPage.this.emClock.isAttachedToWindow()) {
                return;
            }
            SocialPage.this.emClock.setText(SocialPage.emClockText(SocialPage.this.emData));
            SocialPage.this.ui.postDelayed(this, 1000L);
        }
    };
    private final Map<String, List<JSONObject>> zoneBySec = new HashMap();
    private String dosGame = "all";
    private String topGame = "all";
    private String topPeriod = "all";
    private final Map<String, JSONObject> topCache = new HashMap();
    private final List<TopTab> topTabs = new ArrayList();
    private final List<TextView> topGameChips = new ArrayList();
    private final List<TextView> topWeekChips = new ArrayList();
    private volatile int localMods = -1;
    private String conGame = "ts";
    private final Runnable seasonHub = new SocialPage$$ExternalSyntheticLambda323(this);
    private String query = "";
    private final Runnable coopPoll = new AnonymousClass23();
    private int coopSeg = -1;
    private long coopProbeMs = -2;
    private String clanQuery = "";
    private final ArrayList<JSONObject> chatMsgs = new ArrayList<>();
    private int chatSeq = -1;
    private final Runnable chatPoll = new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda324
        @Override // java.lang.Runnable
        public final void run() {
            SocialPage.this.m11080lambda$new$400$rustalkertsSocialPage();
        }
    };
    private boolean edOpen = true;
    private int edPortrait = TAB_COOP;
    private String edFaction = "loner";

    interface GiftResult {
        void done(String str, long j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    interface Reply {
        void done(ShopApi.Reply reply);
    }

    static /* synthetic */ void lambda$coopActions$364(ShopApi.Reply reply) {
    }

    interface Host {
        void badge(int i);

        void close();

        String coopMode();

        default String dmMap() {
            return null;
        }

        default File gameDir() {
            return null;
        }

        void online(int i);

        default void openBattles() {
        }

        void openGiftShop(String str, String str2);

        File shopDir();

        String startCoop(JSONObject jSONObject, String str);

        default void startMpDownload(List<String> list) {
        }

        default List<String> mpMaps(String str) {
            return new ArrayList();
        }

        default void pickImage(Consumer<Uri> consumer) {
            consumer.accept(null);
        }
    }

    static JSONObject myProfile() {
        return meShared;
    }

    SocialPage(Context context, Host host) {
        this.ctx = context;
        this.host = host;
        FrameLayout frameLayout = new FrameLayout(context);
        this.root = frameLayout;
        frameLayout.setClickable(true);
        frameLayout.setBackground(new Scrim());
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        SocialViews.TopBar topBar = new SocialViews.TopBar(context);
        this.top = topBar;
        topBar.listener = new AnonymousClass1(host);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(px(4.0f), px(3.0f), px(4.0f), 0);
        linearLayout.addView(topBar, layoutParams);
        FrameLayout frameLayout2 = new FrameLayout(context);
        this.content = frameLayout2;
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams2.setMargins(px(6.0f), px(2.0f), px(6.0f), px(2.0f));
        linearLayout.addView(frameLayout2, layoutParams2);
        HubViews.TabBar tabBar = new HubViews.TabBar(context);
        this.tabs = tabBar;
        tabBar.listener = new HubViews.TabBar.Listener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda325
            @Override // ru.stalker.ts.HubViews.TabBar.Listener
            public final void onTab(int i) {
                SocialPage.this.m11078lambda$new$0$rustalkertsSocialPage(i);
            }
        };
        linearLayout.addView(tabBar, new LinearLayout.LayoutParams(-1, -2));
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        FrameLayout frameLayout3 = new FrameLayout(context);
        this.layer = frameLayout3;
        frameLayout3.setVisibility(8);
        frameLayout3.setClickable(true);
        frameLayout.addView(frameLayout3, new FrameLayout.LayoutParams(-1, -1));
        TextView text = text("", 13.5f, -1186094, true);
        this.toast = text;
        text.setGravity(17);
        text.setPadding(px(22.0f), px(11.0f), px(22.0f), px(12.0f));
        text.setBackground(new HubViews.Panel(context, false, -535094762, -401468912));
        text.setVisibility(8);
        FrameLayout.LayoutParams layoutParams3 = new FrameLayout.LayoutParams(-2, -2, 49);
        layoutParams3.topMargin = px(54.0f);
        frameLayout.addView(text, layoutParams3);
    }

    /* renamed from: ru.stalker.ts.SocialPage$1, reason: invalid class name */
    class AnonymousClass1 implements SocialViews.TopListener {
        final /* synthetic */ Host val$host;

        AnonymousClass1(Host host) {
            this.val$host = host;
        }

        @Override // ru.stalker.ts.SocialViews.TopListener
        public void onBack() {
            if (SocialPage.this.back()) {
                return;
            }
            this.val$host.close();
        }

        @Override // ru.stalker.ts.SocialViews.TopListener
        public void onTab(int i) {
            SocialPage.this.m11078lambda$new$0$rustalkertsSocialPage(i);
        }

        /* renamed from: lambda$onDm$0$ru-stalker-ts-SocialPage$1, reason: not valid java name */
        /* synthetic */ void m11256lambda$onDm$0$rustalkertsSocialPage$1() {
            SocialPage.this.m11159lambda$renderDossier$248$rustalkertsSocialPage(null);
        }

        @Override // ru.stalker.ts.SocialViews.TopListener
        public void onDm() {
            if (SocialPage.this.me != null) {
                SocialPage.this.go(new Runnable() { // from class: ru.stalker.ts.SocialPage$1$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.AnonymousClass1.this.m11256lambda$onDm$0$rustalkertsSocialPage$1();
                    }
                });
            }
        }

        /* renamed from: lambda$onMe$1$ru-stalker-ts-SocialPage$1, reason: not valid java name */
        /* synthetic */ void m11257lambda$onMe$1$rustalkertsSocialPage$1() {
            SocialPage.this.m11081lambda$openLive$151$rustalkertsSocialPage();
        }

        @Override // ru.stalker.ts.SocialViews.TopListener
        public void onMe() {
            if (SocialPage.this.me == null) {
                SocialPage.this.go(new Runnable() { // from class: ru.stalker.ts.SocialPage$1$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.AnonymousClass1.this.m11257lambda$onMe$1$rustalkertsSocialPage$1();
                    }
                });
            } else {
                SocialPage.this.m11078lambda$new$0$rustalkertsSocialPage(1);
            }
        }
    }

    View view() {
        return this.root;
    }

    void openSection(String str) {
        if ("live".equals(str)) {
            if (this.visible) {
                openLive();
                return;
            } else {
                this.openLiveOnShow = true;
                return;
            }
        }
        if ("legends".equals(str)) {
            this.tab = 0;
            if (!this.visible) {
                this.openLegends = true;
                return;
            } else {
                m11078lambda$new$0$rustalkertsSocialPage(0);
                go(this.legendsScreen);
                return;
            }
        }
        int indexOf = Arrays.asList("zone", "dossier", "top", "friends", "clans", "gifts", "contracts", "coop").indexOf(str);
        if (indexOf < 0) {
            return;
        }
        this.tab = indexOf;
        if (this.visible) {
            m11078lambda$new$0$rustalkertsSocialPage(indexOf);
        } else {
            this.current = null;
        }
    }

    void openCoop() {
        this.tab = TAB_COOP;
        if (this.visible) {
            m11078lambda$new$0$rustalkertsSocialPage(TAB_COOP);
        } else {
            this.current = null;
        }
    }

    void openMp() {
        this.mpAsk = true;
        openCoop();
    }

    void onShow() {
        this.visible = true;
        SocialApi.init(this.ctx, this.host.shopDir());
        JSONObject jSONObject = this.me;
        if (jSONObject != null) {
            meShared = jSONObject;
        }
        SocialApi.pokePresence();
        loadIcons();
        if (this.current == null) {
            m11078lambda$new$0$rustalkertsSocialPage(this.tab);
        }
        if (this.openLiveOnShow) {
            this.openLiveOnShow = false;
            openLive();
        }
        if (this.openLegends) {
            this.openLegends = false;
            go(this.legendsScreen);
        } else if (this.tab == TAB_CONTRACTS && this.layer.getVisibility() != 0) {
            buildContracts();
        }
        if (this.current != null && this.tab == TAB_COOP) {
            this.ui.removeCallbacks(this.coopPoll);
            this.ui.post(this.coopPoll);
        }
        loadMe(false);
        this.ui.removeCallbacks(this.refresh);
        this.ui.postDelayed(this.refresh, 25000L);
        if (this.seq == this.chatSeq) {
            this.ui.removeCallbacks(this.chatPoll);
            this.ui.post(this.chatPoll);
        }
    }

    void profileChanged() {
        this.me = null;
        this.zone = null;
        if (this.visible) {
            loadMe(false);
        }
    }

    void onHide() {
        this.visible = false;
        this.ui.removeCallbacks(this.refresh);
        this.ui.removeCallbacks(this.chatPoll);
        hideKeyboard();
    }

    boolean back() {
        for (int childCount = this.root.getChildCount() - 1; childCount >= 0; childCount--) {
            if (this.root.getChildAt(childCount) instanceof AvatarForge) {
                ((AvatarForge) this.root.getChildAt(childCount)).close();
                return true;
            }
        }
        LivePage livePage = this.live;
        if (livePage != null && livePage.view().getParent() != null) {
            if (!this.live.back()) {
                closeLive();
            }
            return true;
        }
        if (this.layer.getVisibility() == 0) {
            closeLayer();
            return true;
        }
        if (this.liveReturnDepth >= 0 && this.stack.size() == this.liveReturnDepth && this.live != null) {
            this.liveReturnDepth = -1;
            ArrayList<Runnable> arrayList = this.stack;
            Runnable remove = arrayList.remove(arrayList.size() - 1);
            this.current = remove;
            remove.run();
            if (this.live.view().getParent() == null) {
                this.root.addView(this.live.view(), new FrameLayout.LayoutParams(-1, -1));
            }
            return true;
        }
        if (this.stack.isEmpty()) {
            return false;
        }
        ArrayList<Runnable> arrayList2 = this.stack;
        Runnable remove2 = arrayList2.remove(arrayList2.size() - 1);
        this.current = remove2;
        remove2.run();
        return true;
    }

    void pollBadge() {
        SocialApi.init(this.ctx, this.host.shopDir());
        loadMe(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: showTab, reason: merged with bridge method [inline-methods] */
    public void m11078lambda$new$0$rustalkertsSocialPage(int i) {
        hideKeyboard();
        closeLayerQuiet();
        this.stack.clear();
        this.liveReturnDepth = -1;
        this.tab = i;
        this.tabs.sel = i;
        this.tabs.invalidate();
        this.current = null;
        switch (i) {
            case 1:
                go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda250
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m11232lambda$showTab$1$rustalkertsSocialPage();
                    }
                });
                break;
            case 2:
                go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda251
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.buildTop();
                    }
                });
                break;
            case 3:
                go(new SocialPage$$ExternalSyntheticLambda8(this));
                break;
            case 4:
                go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda252
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.buildClans();
                    }
                });
                break;
            case 5:
                go(new SocialPage$$ExternalSyntheticLambda86(this));
                break;
            case TAB_CONTRACTS /* 6 */:
                go(new SocialPage$$ExternalSyntheticLambda253(this));
                break;
            case TAB_COOP /* 7 */:
                go(new SocialPage$$ExternalSyntheticLambda254(this));
                break;
            default:
                go(this.hubScreen);
                break;
        }
    }

    /* renamed from: lambda$showTab$1$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11232lambda$showTab$1$rustalkertsSocialPage() {
        JSONObject jSONObject = this.me;
        if (jSONObject == null) {
            m11081lambda$openLive$151$rustalkertsSocialPage();
        } else {
            m11234lambda$showTop$290$rustalkertsSocialPage(jSONObject.optString("id"));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void go(Runnable runnable) {
        hideKeyboard();
        Runnable runnable2 = this.current;
        if (runnable2 != null) {
            this.stack.add(runnable2);
        }
        this.current = runnable;
        runnable.run();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setScreen(final View view) {
        this.seq++;
        this.top.setVisibility(0);
        int childCount = this.content.getChildCount();
        this.content.addView(view, new FrameLayout.LayoutParams(-1, -1));
        if (childCount == 0) {
            return;
        }
        for (int i = 0; i < childCount; i++) {
            View childAt = this.content.getChildAt(i);
            childAt.animate().cancel();
            childAt.setAlpha(1.0f);
        }
        view.setAlpha(0.0f);
        view.animate().alpha(1.0f).setDuration(150L).withEndAction(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda170
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11227lambda$setScreen$2$rustalkertsSocialPage(view);
            }
        }).start();
    }

    /* renamed from: lambda$setScreen$2$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11227lambda$setScreen$2$rustalkertsSocialPage(View view) {
        if (view.getParent() != this.content) {
            return;
        }
        while (this.content.getChildCount() > 0 && this.content.getChildAt(0) != view) {
            this.content.removeViewAt(0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setLoading(String str) {
        FrameLayout panel = panel();
        TextView text = text(str, 14.0f, -7567756, false);
        text.setGravity(17);
        panel.addView(text, new FrameLayout.LayoutParams(-1, -1));
        setScreen(panel);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setError(String str, final Runnable runnable) {
        if (runnable != null) {
            FrameLayout panel = panel();
            panel.addView(emptyState("empty_radio", "Нет связи", str, "Ещё раз", runnable), new FrameLayout.LayoutParams(-1, -1));
            setScreen(panel);
            return;
        }
        FrameLayout panel2 = panel();
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(17);
        TextView text = text(str, 14.0f, -3159884, false);
        text.setGravity(17);
        linearLayout.addView(text);
        if (runnable != null) {
            SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Ещё раз", false);
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda147
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    runnable.run();
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(190.0f), px(44.0f));
            layoutParams.topMargin = px(14.0f);
            linearLayout.addView(plate, layoutParams);
        }
        panel2.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        setScreen(panel2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void call(final boolean z, final String str, final JSONObject jSONObject, final Reply reply) {
        final int i = this.seq;
        this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda248
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10937lambda$call$5$rustalkertsSocialPage(z, str, jSONObject, i, reply);
            }
        });
    }

    /* renamed from: lambda$call$5$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10937lambda$call$5$rustalkertsSocialPage(boolean z, String str, JSONObject jSONObject, final int i, final Reply reply) {
        final ShopApi.Reply reply2;
        try {
            reply2 = z ? SocialApi.post(str, jSONObject) : SocialApi.get(str);
        } catch (Exception unused) {
            reply2 = null;
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda89
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10936lambda$call$4$rustalkertsSocialPage(i, reply, reply2);
            }
        });
    }

    /* renamed from: lambda$call$4$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10936lambda$call$4$rustalkertsSocialPage(int i, Reply reply, ShopApi.Reply reply2) {
        if (i == this.seq) {
            reply.done(reply2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void loadMe(final boolean z) {
        this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda109
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11047lambda$loadMe$8$rustalkertsSocialPage(z);
            }
        });
    }

    /* renamed from: lambda$loadMe$8$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11047lambda$loadMe$8$rustalkertsSocialPage(final boolean z) {
        ShopApi.Reply reply = null;
        long j = -1;
        try {
            reply = SocialApi.get("me?id=" + SocialApi.id(this.ctx));
            ShopApi.Reply reply2 = ShopApi.get(this.host.shopDir(), "wallet?w=" + ShopApi.wallet(this.ctx));
            if (reply2.ok()) {
                j = reply2.body.optLong("balance", -1L);
            }
        } catch (Exception unused) {
        }
        final ShopApi.Reply reply3 = reply;
        final long j2 = j;
        this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda435
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11046lambda$loadMe$7$rustalkertsSocialPage(j2, reply3, z);
            }
        });
    }

    /* renamed from: lambda$loadMe$7$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11046lambda$loadMe$7$rustalkertsSocialPage(long j, ShopApi.Reply reply, boolean z) {
        if (j >= 0) {
            this.balance = j;
        }
        this.top.balance = this.balance;
        if (reply == null) {
            this.top.invalidate();
            return;
        }
        if (reply.code == 404 && "no profile".equals(reply.body.optString("error"))) {
            String optString = reply.body.optString("moved", "");
            if (optString.matches("[0-9a-f]{40}") && !optString.equals(SocialApi.id(this.ctx))) {
                SocialApi.useProfile(this.ctx, optString);
                this.afterRestore = true;
                loadMe(z);
                return;
            }
            this.googleOn = reply.body.optBoolean("gon");
            boolean z2 = this.me != null;
            this.me = null;
            this.meLoaded = true;
            setCounters(null);
            this.host.online(reply.body.optInt("online", -1));
            this.top.online = reply.body.optInt("online", -1);
            this.top.nick = null;
            this.top.invalidate();
            if (z2 && this.visible) {
                m11078lambda$new$0$rustalkertsSocialPage(0);
                return;
            }
            return;
        }
        if (reply.ok()) {
            boolean z3 = this.me == null;
            JSONObject optJSONObject = reply.body.optJSONObject("profile");
            this.me = optJSONObject;
            meShared = optJSONObject;
            this.meLoaded = true;
            this.google = reply.body.optJSONObject("google");
            this.tgLink = reply.body.optJSONObject("tg");
            JSONObject jSONObject = this.google;
            this.googleOn = jSONObject != null && jSONObject.optBoolean("on");
            if (this.afterRestore && this.me != null) {
                this.afterRestore = false;
                if (this.visible) {
                    this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda445
                        @Override // java.lang.Runnable
                        public final void run() {
                            SocialPage.this.m11045lambda$loadMe$6$rustalkertsSocialPage();
                        }
                    });
                }
            }
            setCounters(reply.body.optJSONObject("counters"));
            SocialViews.TopBar topBar = this.top;
            JSONObject jSONObject2 = this.me;
            topBar.nick = jSONObject2 != null ? jSONObject2.optString("nick") : null;
            SocialViews.TopBar topBar2 = this.top;
            JSONObject jSONObject3 = this.me;
            topBar2.portrait = jSONObject3 != null ? jSONObject3.optInt("portrait", 1) : 1;
            this.top.invalidate();
            if (this.me != null && z3) {
                relinkWallet();
                loadSeasonLeague();
            }
            loadContractsBadge();
            if (z3 && this.me != null && this.zone != null && this.current == this.zoneScreen && this.visible) {
                renderZone();
            }
            if (this.zone != null && this.current == this.hubScreen && this.visible) {
                renderHub();
            }
        }
    }

    /* renamed from: lambda$loadMe$6$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11045lambda$loadMe$6$rustalkertsSocialPage() {
        m11078lambda$new$0$rustalkertsSocialPage(0);
    }

    private void setCounters(JSONObject jSONObject) {
        this.badgeFriends = jSONObject == null ? 0 : jSONObject.optInt("friends");
        this.badgeGifts = jSONObject == null ? 0 : jSONObject.optInt("gifts");
        this.badgeClan = jSONObject == null ? 0 : jSONObject.optInt("clan");
        this.chatTop = (jSONObject == null || jSONObject.isNull("chat")) ? null : jSONObject.optString("chat");
        int i = this.top.dm;
        this.top.dm = jSONObject != null ? jSONObject.optInt("dm") : 0;
        if (i != this.top.dm && this.current == this.hubScreen && this.zone != null) {
            this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda356
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.renderHub();
                }
            });
        }
        this.tabs.badges[3] = this.badgeFriends;
        this.tabs.invalidate();
        this.tabs.badges[5] = this.badgeGifts;
        this.tabs.invalidate();
        this.tabs.badges[4] = clanBadge() + chatBadge();
        this.tabs.invalidate();
        if (jSONObject != null && jSONObject.has("online")) {
            this.top.online = jSONObject.optInt("online");
            this.host.online(jSONObject.optInt("online"));
        }
        this.top.invalidate();
        this.host.badge(this.badgeFriends + this.badgeGifts + clanBadge() + this.badgeContracts + chatBadge() + this.top.dm);
    }

    private void relinkWallet() {
        JSONObject jSONObject = this.me;
        if (jSONObject == null) {
            return;
        }
        JSONArray optJSONArray = jSONObject.optJSONArray("games");
        if (optJSONArray != null) {
            for (int i = 0; i < optJSONArray.length(); i++) {
                if ("cop".equals(optJSONArray.optString(i))) {
                    return;
                }
            }
        }
        final JSONObject body = SocialApi.body("nick", this.me.optString("nick"), "bio", this.me.optString("bio"), "faction", this.me.optString("faction"), "w", ShopApi.wallet(this.ctx));
        this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda172
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11118lambda$relinkWallet$10$rustalkertsSocialPage(body);
            }
        });
    }

    /* renamed from: lambda$relinkWallet$10$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11118lambda$relinkWallet$10$rustalkertsSocialPage(JSONObject jSONObject) {
        try {
            final ShopApi.Reply post = SocialApi.post("me", jSONObject);
            if (post.ok()) {
                this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda211
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m11119lambda$relinkWallet$9$rustalkertsSocialPage(post);
                    }
                });
            }
        } catch (Exception unused) {
        }
    }

    /* renamed from: lambda$relinkWallet$9$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11119lambda$relinkWallet$9$rustalkertsSocialPage(ShopApi.Reply reply) {
        this.me = reply.body.optJSONObject("profile");
    }

    private void loadIcons() {
        if (this.iconsLoaded) {
            return;
        }
        this.iconsLoaded = true;
        final File shopDir = this.host.shopDir();
        this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda342
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11043lambda$loadIcons$12$rustalkertsSocialPage(shopDir);
            }
        });
    }

    /* renamed from: lambda$loadIcons$12$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11043lambda$loadIcons$12$rustalkertsSocialPage(File file) {
        int i;
        int i2;
        int i3;
        int i4;
        int i5;
        char c;
        int[][] iArr;
        final HashMap hashMap = new HashMap();
        final HashMap hashMap2 = new HashMap();
        if (file != null) {
            try {
                if (new File(file, "catalog.json").isFile()) {
                    JSONArray jSONArray = new JSONObject(new String(ShopPage.readAll(new File(file, "catalog.json")), "UTF-8")).getJSONArray("items");
                    Bitmap readDds = ShopPage.readDds(ShopPage.readAll(new File(file, "ui_icon_equipment.dds")));
                    int i6 = 0;
                    int i7 = 0;
                    int i8 = 0;
                    int i9 = 0;
                    while (true) {
                        i = 4;
                        i2 = 1;
                        if (i7 >= jSONArray.length()) {
                            break;
                        }
                        JSONArray optJSONArray = jSONArray.getJSONObject(i7).optJSONArray("g");
                        if (optJSONArray != null && optJSONArray.length() >= 4) {
                            i8 = Math.max(i8, optJSONArray.getInt(0) + optJSONArray.getInt(2));
                            i9 = Math.max(i9, optJSONArray.getInt(1) + optJSONArray.getInt(3));
                        }
                        i7++;
                    }
                    int iconCell = ShopPage.iconCell(readDds, i8, i9);
                    int i10 = 0;
                    while (i10 < jSONArray.length()) {
                        JSONObject jSONObject = jSONArray.getJSONObject(i10);
                        String optString = jSONObject.optString("s");
                        hashMap2.put(optString, jSONObject.optString("n").replace("\"", "").trim());
                        JSONArray optJSONArray2 = jSONObject.optJSONArray("g");
                        if (optJSONArray2 != null && optJSONArray2.length() >= i) {
                            int i11 = optJSONArray2.getInt(i6) * iconCell;
                            int i12 = optJSONArray2.getInt(i2) * iconCell;
                            int i13 = optJSONArray2.getInt(2) * iconCell;
                            int i14 = optJSONArray2.getInt(3) * iconCell;
                            if (i11 >= 0 && i12 >= 0 && i13 > 0 && i14 > 0 && i11 < readDds.getWidth() && i12 < readDds.getHeight()) {
                                JSONArray optJSONArray3 = jSONObject.optJSONArray("e");
                                if (optJSONArray3 == null || optJSONArray3.length() <= 0) {
                                    iArr = null;
                                } else {
                                    iArr = new int[optJSONArray3.length()][];
                                    int i15 = i6;
                                    while (i15 < optJSONArray3.length()) {
                                        JSONArray jSONArray2 = optJSONArray3.getJSONArray(i15);
                                        iArr[i15] = new int[]{jSONArray2.getInt(i6), jSONArray2.getInt(i2), jSONArray2.getInt(2), jSONArray2.getInt(3), jSONArray2.getInt(4), jSONArray2.getInt(5)};
                                        i15++;
                                        i2 = 1;
                                    }
                                }
                                i3 = i10;
                                c = 3;
                                i4 = 1;
                                i5 = 4;
                                hashMap.put(optString, ShopPage.composeIcon(readDds, iconCell, optJSONArray2.getInt(i6), optJSONArray2.getInt(1), optJSONArray2.getInt(2), optJSONArray2.getInt(3), iArr));
                                i10 = i3 + 1;
                                i = i5;
                                i2 = i4;
                                i6 = 0;
                            }
                            i3 = i10;
                            i4 = i2;
                            c = 3;
                            i5 = 4;
                            i10 = i3 + 1;
                            i = i5;
                            i2 = i4;
                            i6 = 0;
                        }
                        i3 = i10;
                        i4 = i2;
                        i5 = i;
                        c = 3;
                        i10 = i3 + 1;
                        i = i5;
                        i2 = i4;
                        i6 = 0;
                    }
                }
            } catch (Throwable unused) {
            }
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda274
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11042lambda$loadIcons$11$rustalkertsSocialPage(hashMap, hashMap2);
            }
        });
    }

    /* renamed from: lambda$loadIcons$11$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11042lambda$loadIcons$11$rustalkertsSocialPage(Map map, Map map2) {
        this.icons.putAll(map);
        this.itemNames.putAll(map2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildZone() {
        this.tab = 0;
        if (this.zone == null) {
            setLoading("Сканирую Зону…");
        } else {
            renderZone();
        }
        loadZone(false);
        if (this.zoneChip == 3) {
            loadFeed();
        }
        if (this.terrData == null || this.zoneChip == 4) {
            loadWars();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void loadZone(final boolean z) {
        String str;
        JSONObject jSONObject = this.me;
        if (jSONObject != null) {
            str = "zone?lv=2&me=" + jSONObject.optString("id");
        } else {
            str = "zone?lv=2";
        }
        call(false, str, null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda229
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m11058lambda$loadZone$13$rustalkertsSocialPage(z, reply);
            }
        });
    }

    /* renamed from: lambda$loadZone$13$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11058lambda$loadZone$13$rustalkertsSocialPage(boolean z, ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            if (z || this.zone != null) {
                return;
            }
            setError("Нет связи с Зоной. Проверьте интернет.", new SocialPage$$ExternalSyntheticLambda257(this));
            return;
        }
        JSONObject jSONObject = reply.body;
        this.zone = jSONObject;
        int optInt = jSONObject.optInt("online");
        this.top.online = optInt;
        this.top.invalidate();
        this.host.online(optInt);
        Runnable runnable = this.current;
        if (runnable == this.zoneScreen) {
            renderZone();
        } else if (runnable == this.hubScreen) {
            renderHub();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: buildJoin, reason: merged with bridge method [inline-methods] */
    public void m11081lambda$openLive$151$rustalkertsSocialPage() {
        if (this.me != null) {
            m11078lambda$new$0$rustalkertsSocialPage(0);
            return;
        }
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setBackground(new SocialArt.Nine(this.ctx, SocialArt.WINDOW, 0.2f));
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_join_bg));
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        layoutParams.setMargins(px(5.0f), px(5.0f), px(5.0f), px(5.0f));
        frameLayout.addView(imageView, layoutParams);
        View view = new View(this.ctx);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-234486267, -1073347067, 394757}));
        frameLayout.addView(view, layoutParams);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(16);
        linearLayout.setPadding(px(28.0f), px(14.0f), px(14.0f), px(14.0f));
        TextView text = text("СООБЩЕСТВО СТАЛКЕРОВ", 10.0f, -11347768, true);
        text.setLetterSpacing(0.25f);
        linearLayout.addView(text);
        TextView text2 = text("ВХОД В ЗОНУ", 26.0f, -1186094, true);
        text2.setLetterSpacing(0.08f);
        linearLayout.addView(text2);
        TextView text3 = text("Позывной и лицо уже подобраны — смените, если хочется, и жмите «В Зону». Остальное настроите в досье", 12.0f, -3159884, false);
        text3.setPadding(0, px(4.0f), 0, px(10.0f));
        linearLayout.addView(text3);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        final int[] iArr = {this.edPortrait};
        final SocialViews.Avatar avatar = new SocialViews.Avatar(this.ctx, 1, iArr[0]);
        avatar.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda357
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                SocialPage.lambda$buildJoin$14(iArr, avatar, view2);
            }
        });
        linearLayout2.addView(avatar, new LinearLayout.LayoutParams(px(66.0f), px(66.0f)));
        final EditText field = field("Позывной", "", 16, true);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, px(48.0f), 1.0f);
        layoutParams2.leftMargin = px(10.0f);
        linearLayout2.addView(field, layoutParams2);
        TextView text4 = text("⟳", 22.0f, -1006284, true);
        text4.setGravity(17);
        linearLayout2.addView(text4, lpLeftSized(TAB_CONTRACTS, 44, 48));
        pressable(text4);
        linearLayout.addView(linearLayout2);
        final Runnable runnable = new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda358
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10892lambda$buildJoin$16$rustalkertsSocialPage(field, iArr, avatar);
            }
        };
        text4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda359
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                runnable.run();
            }
        });
        final SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "В Зону", true);
        plate.textDp = 17.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda360
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                SocialPage.this.m10894lambda$buildJoin$19$rustalkertsSocialPage(field, plate, iArr, view2);
            }
        });
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, px(50.0f));
        layoutParams3.topMargin = px(12.0f);
        linearLayout.addView(plate, layoutParams3);
        TextView text5 = text("Настроить подробно: группировка, о себе", 11.5f, -7567756, false);
        text5.setPadding(0, px(8.0f), 0, px(4.0f));
        text5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda361
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                SocialPage.this.m10896lambda$buildJoin$21$rustalkertsSocialPage(view2);
            }
        });
        linearLayout.addView(text5);
        if (this.googleOn) {
            TextView text6 = text("Играли на другом телефоне? Вернуть профиль через Гугл", 11.5f, -11347768, false);
            text6.setPadding(0, px(4.0f), 0, px(4.0f));
            text6.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda362
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    SocialPage.this.m10897lambda$buildJoin$22$rustalkertsSocialPage(view2);
                }
            });
            linearLayout.addView(text6);
        }
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(Math.min(px(420.0f), (int) (this.ctx.getResources().getDisplayMetrics().widthPixels * 0.5f)), -1, 8388611));
        setScreen(frameLayout);
        runnable.run();
    }

    static /* synthetic */ void lambda$buildJoin$14(int[] iArr, SocialViews.Avatar avatar, View view) {
        int i = (iArr[0] % 30) + 1;
        iArr[0] = i;
        avatar.set(i);
    }

    /* renamed from: lambda$buildJoin$16$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10892lambda$buildJoin$16$rustalkertsSocialPage(final EditText editText, final int[] iArr, final SocialViews.Avatar avatar) {
        call(false, "suggest", null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda315
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.lambda$buildJoin$15(editText, iArr, avatar, reply);
            }
        });
    }

    static /* synthetic */ void lambda$buildJoin$15(EditText editText, int[] iArr, SocialViews.Avatar avatar, ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            return;
        }
        editText.setText(reply.body.optString("nick"));
        editText.setSelection(editText.getText().length());
        int max = Math.max(1, Math.min(30, reply.body.optInt("portrait", iArr[0])));
        iArr[0] = max;
        avatar.set(max);
    }

    /* renamed from: lambda$buildJoin$19$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10894lambda$buildJoin$19$rustalkertsSocialPage(EditText editText, final SocialViews.Plate plate, int[] iArr, View view) {
        hideKeyboard();
        final String trim = editText.getText().toString().trim();
        if (trim.length() < 3) {
            toast("Позывной — от 3 букв", false);
            return;
        }
        plate.busy = true;
        plate.invalidate();
        call(true, "me", SocialApi.body("nick", trim, "bio", "", "faction", this.edFaction, "portrait", Integer.valueOf(iArr[0]), "w", ShopApi.wallet(this.ctx)), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda343
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10893lambda$buildJoin$18$rustalkertsSocialPage(plate, trim, reply);
            }
        });
    }

    /* renamed from: lambda$buildJoin$18$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10893lambda$buildJoin$18$rustalkertsSocialPage(SocialViews.Plate plate, String str, ShopApi.Reply reply) {
        plate.busy = false;
        plate.invalidate();
        if (reply == null) {
            toast("Нет связи с сервером", false);
            return;
        }
        if (!reply.ok()) {
            toast(SocialApi.error(reply), false);
            return;
        }
        this.me = reply.body.optJSONObject("profile");
        setCounters(reply.body.optJSONObject("counters"));
        SocialViews.TopBar topBar = this.top;
        JSONObject jSONObject = this.me;
        topBar.nick = jSONObject == null ? null : jSONObject.optString("nick");
        SocialViews.TopBar topBar2 = this.top;
        JSONObject jSONObject2 = this.me;
        topBar2.portrait = jSONObject2 == null ? 1 : jSONObject2.optInt("portrait", 1);
        this.top.invalidate();
        toast("Добро пожаловать в Зону, " + str + "!", true);
        SocialApi.pokePresence();
        loadContractsBadge();
        m11078lambda$new$0$rustalkertsSocialPage(0);
    }

    /* renamed from: lambda$buildJoin$20$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10895lambda$buildJoin$20$rustalkertsSocialPage() {
        buildEditor(true);
    }

    /* renamed from: lambda$buildJoin$21$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10896lambda$buildJoin$21$rustalkertsSocialPage(View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda91
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10895lambda$buildJoin$20$rustalkertsSocialPage();
            }
        });
    }

    /* renamed from: lambda$buildJoin$22$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10897lambda$buildJoin$22$rustalkertsSocialPage(View view) {
        googleStart("restore", null);
    }

    private void fillGoogle() {
        String str;
        LinearLayout linearLayout = this.googleBox;
        if (linearLayout == null) {
            return;
        }
        linearLayout.removeAllViews();
        JSONObject jSONObject = this.google;
        final boolean z = jSONObject != null && jSONObject.optBoolean("linked");
        JSONObject jSONObject2 = this.google;
        String str2 = "";
        String optString = (jSONObject2 == null || jSONObject2.isNull("email")) ? "" : this.google.optString("email");
        if (z) {
            if (!optString.isEmpty()) {
                str2 = ": " + optString;
            }
            str = "Привязан" + str2 + ". На новом телефоне профиль вернётся входом в этот аккаунт";
        } else {
            str = "Привяжите аккаунт — на новом телефоне профиль вернётся входом в него";
        }
        TextView text = text(str, 11.5f, -3159884, false);
        text.setPadding(0, px(4.0f), 0, px(6.0f));
        this.googleBox.addView(text);
        final SocialViews.Plate plate = new SocialViews.Plate(this.ctx, z ? "Отвязать" : "Привязать", false);
        plate.textDp = 13.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda329
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10988lambda$fillGoogle$23$rustalkertsSocialPage(z, plate, view);
            }
        });
        this.googleBox.addView(plate, new LinearLayout.LayoutParams(px(170.0f), px(40.0f)));
    }

    /* renamed from: lambda$fillGoogle$23$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10988lambda$fillGoogle$23$rustalkertsSocialPage(boolean z, SocialViews.Plate plate, View view) {
        if (z) {
            confirm("Отвязать аккаунт Гугл? Вернуть профиль на новом телефоне будет нельзя, пока не привяжете снова", "Отвязать", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda427
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.googleUnlink();
                }
            });
        } else {
            googleStart("link", plate);
        }
    }

    private void googleStart(String str, final SocialViews.Plate plate) {
        if (plate != null) {
            plate.busy = true;
            plate.invalidate();
        }
        Context context = this.ctx;
        Activity activity = context instanceof Activity ? (Activity) context : null;
        if (activity == null) {
            toast("Вход через Гугл недоступен", false);
        } else {
            GoogleAuth.start(activity, str, new GoogleAuth.Done() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda519
                @Override // ru.stalker.ts.GoogleAuth.Done
                public final void done(String str2, String str3, String str4, String str5) {
                    SocialPage.this.m10995lambda$googleStart$24$rustalkertsSocialPage(plate, str2, str3, str4, str5);
                }
            });
        }
    }

    /* renamed from: lambda$googleStart$24$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10995lambda$googleStart$24$rustalkertsSocialPage(SocialViews.Plate plate, String str, String str2, String str3, String str4) {
        if (plate != null) {
            plate.busy = false;
            plate.invalidate();
        }
        if ("linked".equals(str)) {
            try {
                if (this.google == null) {
                    this.google = new JSONObject().put("on", true);
                }
                JSONObject put = this.google.put("linked", true);
                Object obj = str2;
                if (str2 == null) {
                    obj = JSONObject.NULL;
                }
                put.put("email", obj);
            } catch (Exception unused) {
            }
            LinearLayout linearLayout = this.googleBox;
            if (linearLayout != null && linearLayout.isAttachedToWindow()) {
                fillGoogle();
            }
        } else if ("restored".equals(str) && str3 != null) {
            SocialApi.useProfile(this.ctx, str3);
            this.me = null;
            this.zone = null;
            this.afterRestore = true;
            SocialApi.pokePresence();
            loadMe(false);
        }
        String message = GoogleAuth.message(str, str4);
        if (message != null) {
            toast(message, "linked".equals(str) || "restored".equals(str));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void googleUnlink() {
        call(true, "google/unlink", SocialApi.body(new Object[0]), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda300
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10996lambda$googleUnlink$25$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$googleUnlink$25$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10996lambda$googleUnlink$25$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null) {
            toast("Нет связи с сервером", false);
            return;
        }
        if (!reply.ok()) {
            toast(SocialApi.error(reply), false);
            return;
        }
        try {
            JSONObject jSONObject = this.google;
            if (jSONObject != null) {
                jSONObject.put("linked", false).put("email", JSONObject.NULL);
            }
        } catch (Exception unused) {
        }
        toast("Аккаунт Гугл отвязан", true);
        fillGoogle();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean tgLinked() {
        JSONObject jSONObject = this.tgLink;
        return jSONObject != null && jSONObject.optBoolean("linked");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void fillTg() {
        String str;
        String str2;
        LinearLayout linearLayout = this.tgBox;
        if (linearLayout == null) {
            return;
        }
        linearLayout.removeAllViews();
        boolean tgLinked = tgLinked();
        String str3 = "";
        if (!tgLinked) {
            str = "";
        } else {
            String optString = this.tgLink.isNull("username") ? "" : this.tgLink.optString("username");
            str = this.tgLink.isNull("name") ? "" : this.tgLink.optString("name");
            if (!optString.isEmpty()) {
                str = "@" + optString;
            }
        }
        if (tgLinked) {
            if (!str.isEmpty()) {
                str3 = ": " + str;
            }
            str2 = "Привязан" + str3 + ". Бот «КПК» пришлёт вызов на битву вашему клану, в чатах «Сталкер Мобайл» — ваша метка";
        } else {
            str2 = "Привяжите — бот «КПК» будет присылать вызовы на битву вашему клану, а в чатах «Сталкер Мобайл» появится ваша метка";
        }
        TextView text = text(str2, 11.5f, -3159884, false);
        text.setPadding(0, px(4.0f), 0, px(6.0f));
        this.tgBox.addView(text);
        final SocialViews.Plate plate = new SocialViews.Plate(this.ctx, tgLinked ? "Отвязать" : "Привязать", false);
        plate.textDp = 13.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda152
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10989lambda$fillTg$26$rustalkertsSocialPage(plate, view);
            }
        });
        this.tgBox.addView(plate, new LinearLayout.LayoutParams(px(170.0f), px(40.0f)));
    }

    /* renamed from: lambda$fillTg$26$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10989lambda$fillTg$26$rustalkertsSocialPage(SocialViews.Plate plate, View view) {
        if (plate.busy) {
            return;
        }
        if (tgLinked()) {
            confirm("Отвязать Телеграм? Бот перестанет присылать вызовы на битву, метка в чатах пропадёт", "Отвязать", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda191
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.tgUnlink();
                }
            });
        } else {
            tgStart(plate);
        }
    }

    private void tgStart(final SocialViews.Plate plate) {
        plate.busy = true;
        plate.invalidate();
        final JSONObject body = SocialApi.body(new Object[0]);
        this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda363
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11241lambda$tgStart$28$rustalkertsSocialPage(body, plate);
            }
        });
    }

    /* renamed from: lambda$tgStart$28$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11241lambda$tgStart$28$rustalkertsSocialPage(JSONObject jSONObject, final SocialViews.Plate plate) {
        final ShopApi.Reply reply;
        try {
            reply = SocialApi.site("kpk/link", jSONObject);
        } catch (Exception unused) {
            reply = null;
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda75
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11240lambda$tgStart$27$rustalkertsSocialPage(plate, reply);
            }
        });
    }

    /* renamed from: lambda$tgStart$27$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11240lambda$tgStart$27$rustalkertsSocialPage(SocialViews.Plate plate, ShopApi.Reply reply) {
        plate.busy = false;
        plate.invalidate();
        if (reply == null) {
            toast("Нет связи с сервером", false);
            return;
        }
        String optString = reply.ok() ? reply.body.optString("url") : "";
        if (optString.isEmpty()) {
            toast(reply.ok() ? "Бот сейчас недоступен" : SocialApi.error(reply), false);
            return;
        }
        try {
            Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(optString));
            intent.addFlags(268435456);
            this.ctx.startActivity(intent);
            toast("В Телеграме нажмите «Старт» — профиль привяжется", true);
            this.tgWatch = 24;
            this.ui.postDelayed(this.tgCheck, 5000L);
        } catch (Exception unused) {
            toast("Не открылся Телеграм — установите его и попробуйте снова", false);
        }
    }

    /* renamed from: ru.stalker.ts.SocialPage$3, reason: invalid class name */
    class AnonymousClass3 implements Runnable {
        AnonymousClass3() {
        }

        @Override // java.lang.Runnable
        public void run() {
            SocialPage socialPage = SocialPage.this;
            int i = socialPage.tgWatch;
            socialPage.tgWatch = i - 1;
            if (i <= 0 || SocialPage.this.tgLinked()) {
                return;
            }
            final String str = "me?id=" + SocialApi.id(SocialPage.this.ctx);
            SocialPage.this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$3$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.AnonymousClass3.this.m11267lambda$run$1$rustalkertsSocialPage$3(str);
                }
            });
        }

        /* renamed from: lambda$run$1$ru-stalker-ts-SocialPage$3, reason: not valid java name */
        /* synthetic */ void m11267lambda$run$1$rustalkertsSocialPage$3(String str) {
            final ShopApi.Reply reply;
            try {
                reply = SocialApi.get(str);
            } catch (Exception unused) {
                reply = null;
            }
            SocialPage.this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$3$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.AnonymousClass3.this.m11266lambda$run$0$rustalkertsSocialPage$3(reply);
                }
            });
        }

        /* renamed from: lambda$run$0$ru-stalker-ts-SocialPage$3, reason: not valid java name */
        /* synthetic */ void m11266lambda$run$0$rustalkertsSocialPage$3(ShopApi.Reply reply) {
            JSONObject optJSONObject = (reply == null || !reply.ok()) ? null : reply.body.optJSONObject("tg");
            if (optJSONObject == null || !optJSONObject.optBoolean("linked")) {
                SocialPage.this.ui.postDelayed(SocialPage.this.tgCheck, 5000L);
                return;
            }
            SocialPage.this.tgLink = optJSONObject;
            SocialPage.this.tgWatch = 0;
            SocialPage.this.toast("Телеграм привязан", true);
            if (SocialPage.this.tgBox == null || !SocialPage.this.tgBox.isAttachedToWindow()) {
                return;
            }
            SocialPage.this.fillTg();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void tgUnlink() {
        final JSONObject body = SocialApi.body("unlink", true);
        this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda137
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11243lambda$tgUnlink$30$rustalkertsSocialPage(body);
            }
        });
    }

    /* renamed from: lambda$tgUnlink$30$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11243lambda$tgUnlink$30$rustalkertsSocialPage(JSONObject jSONObject) {
        final ShopApi.Reply reply;
        try {
            reply = SocialApi.site("kpk/link", jSONObject);
        } catch (Exception unused) {
            reply = null;
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda144
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11242lambda$tgUnlink$29$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$tgUnlink$29$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11242lambda$tgUnlink$29$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null) {
            toast("Нет связи с сервером", false);
        } else {
            if (!reply.ok()) {
                toast(SocialApi.error(reply), false);
                return;
            }
            this.tgLink = null;
            toast("Телеграм отвязан", true);
            fillTg();
        }
    }

    /* renamed from: ru.stalker.ts.SocialPage$4, reason: invalid class name */
    class AnonymousClass4 implements Runnable {
        AnonymousClass4() {
        }

        @Override // java.lang.Runnable
        public void run() {
            if (!SocialPage.this.visible || SocialPage.this.dmPeer == null || SocialPage.this.dmList == null || SocialPage.this.me == null) {
                return;
            }
            if (!SocialPage.this.dmList.isAttachedToWindow()) {
                SocialPage.this.dmPeer = null;
                return;
            }
            final String str = SocialPage.this.dmPeer;
            final String str2 = "dm?id=" + SocialPage.this.me.optString("id") + "&with=" + str + "&after=" + SocialPage.this.dmLast;
            SocialPage.this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$4$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.AnonymousClass4.this.m11269lambda$run$1$rustalkertsSocialPage$4(str2, str);
                }
            });
        }

        /* renamed from: lambda$run$1$ru-stalker-ts-SocialPage$4, reason: not valid java name */
        /* synthetic */ void m11269lambda$run$1$rustalkertsSocialPage$4(String str, final String str2) {
            final ShopApi.Reply reply;
            try {
                reply = SocialApi.get(str);
            } catch (Exception unused) {
                reply = null;
            }
            SocialPage.this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$4$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.AnonymousClass4.this.m11268lambda$run$0$rustalkertsSocialPage$4(reply, str2);
                }
            });
        }

        /* renamed from: lambda$run$0$ru-stalker-ts-SocialPage$4, reason: not valid java name */
        /* synthetic */ void m11268lambda$run$0$rustalkertsSocialPage$4(ShopApi.Reply reply, String str) {
            if (reply != null && reply.ok() && str.equals(SocialPage.this.dmPeer)) {
                SocialPage.this.dmAppend(reply.body.optJSONArray("list"));
            }
            if (str.equals(SocialPage.this.dmPeer)) {
                SocialPage.this.ui.postDelayed(SocialPage.this.dmPoll, 5000L);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: buildDm, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public void m11159lambda$renderDossier$248$rustalkertsSocialPage(String str) {
        this.ui.removeCallbacks(this.dmPoll);
        this.dmPeer = null;
        this.dmList = null;
        if (this.me == null) {
            m11081lambda$openLive$151$rustalkertsSocialPage();
        } else if (str == null) {
            buildDmThreads();
        } else {
            buildDmChat(str);
        }
    }

    private void buildDmThreads() {
        setLoading("Настраиваю рацию…");
        call(false, "dm?id=" + this.me.optString("id"), null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda269
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10870lambda$buildDmThreads$35$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$buildDmThreads$31$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10866lambda$buildDmThreads$31$rustalkertsSocialPage() {
        m11159lambda$renderDossier$248$rustalkertsSocialPage(null);
    }

    /* renamed from: lambda$buildDmThreads$35$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10870lambda$buildDmThreads$35$rustalkertsSocialPage(ShopApi.Reply reply) {
        String str;
        boolean z;
        if (reply == null || !reply.ok()) {
            setError(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda38
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m10866lambda$buildDmThreads$31$rustalkertsSocialPage();
                }
            });
            return;
        }
        JSONArray optJSONArray = reply.body.optJSONArray("threads");
        FrameLayout panel = panel();
        if (optJSONArray == null || optJSONArray.length() == 0) {
            panel.addView(emptyState("empty_radio", "Тишина на частоте", "Пишите друзьям: откройте досье друга и нажмите «Написать»", "К друзьям", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda39
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m10867lambda$buildDmThreads$32$rustalkertsSocialPage();
                }
            }), new FrameLayout.LayoutParams(-1, -1));
            setScreen(panel);
            return;
        }
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        boolean z2 = true;
        linearLayout.setOrientation(1);
        linearLayout.addView(header("Личные сообщения", String.valueOf(optJSONArray.length())));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        int i = 0;
        while (i < optJSONArray.length()) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i);
            JSONObject optJSONObject2 = optJSONObject.optJSONObject("peer");
            JSONObject optJSONObject3 = optJSONObject.optJSONObject("last");
            if (optJSONObject2 == null) {
                z = z2;
            } else {
                LinearLayout linearLayout3 = new LinearLayout(this.ctx);
                linearLayout3.setOrientation(0);
                linearLayout3.setGravity(16);
                linearLayout3.setBackground(new HubViews.Panel(this.ctx, false, -535094762, -401468912));
                linearLayout3.setPadding(px(10.0f), px(6.0f), px(12.0f), px(6.0f));
                SocialViews.Avatar avatarOf = SocialViews.avatarOf(this.ctx, 0, optJSONObject2);
                avatarOf.state = SocialViews.stateOf(optJSONObject2);
                linearLayout3.addView(avatarOf, new LinearLayout.LayoutParams(px(40.0f), px(40.0f)));
                LinearLayout linearLayout4 = new LinearLayout(this.ctx);
                linearLayout4.setOrientation(1);
                linearLayout4.addView(text(optJSONObject2.optString("nick"), 14.0f, -1186094, true));
                str = "";
                if (optJSONObject3 != null) {
                    str = optJSONObject3.optBoolean("mine") ? "Вы: " : "";
                    str = str + optJSONObject3.optString("text");
                }
                TextView text = text(str, 12.0f, optJSONObject.optInt("unread") > 0 ? -1186094 : -7567756, false);
                text.setSingleLine(true);
                text.setEllipsize(TextUtils.TruncateAt.END);
                linearLayout4.addView(text);
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
                layoutParams.leftMargin = px(10.0f);
                linearLayout3.addView(linearLayout4, layoutParams);
                if (optJSONObject3 != null) {
                    linearLayout3.addView(text(feedAgo(optJSONObject3.optLong("at")), 10.5f, -7567756, false), lpLeft(8));
                }
                int optInt = optJSONObject.optInt("unread");
                if (optInt > 0) {
                    z = true;
                    TextView text2 = text(optInt > 99 ? "99+" : String.valueOf(optInt), 11.0f, -1, true);
                    text2.setGravity(17);
                    text2.setPadding(px(6.0f), 0, px(6.0f), 0);
                    GradientDrawable gradientDrawable = new GradientDrawable();
                    gradientDrawable.setColor(-1748161);
                    gradientDrawable.setCornerRadius(px(9.0f));
                    text2.setBackground(gradientDrawable);
                    linearLayout3.addView(text2, lpLeftSized(8, 22, 18));
                } else {
                    z = true;
                }
                final String optString = optJSONObject2.optString("id");
                linearLayout3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda40
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        SocialPage.this.m10869lambda$buildDmThreads$34$rustalkertsSocialPage(optString, view);
                    }
                });
                pressable(linearLayout3);
                linearLayout2.addView(linearLayout3, rowLp());
            }
            i++;
            z2 = z;
        }
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams2.topMargin = px(6.0f);
        linearLayout.addView(scroll(linearLayout2), layoutParams2);
        panel.addView(linearLayout);
        setScreen(panel);
    }

    /* renamed from: lambda$buildDmThreads$32$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10867lambda$buildDmThreads$32$rustalkertsSocialPage() {
        m11078lambda$new$0$rustalkertsSocialPage(3);
    }

    /* renamed from: lambda$buildDmThreads$34$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10869lambda$buildDmThreads$34$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda217
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10868lambda$buildDmThreads$33$rustalkertsSocialPage(str);
            }
        });
    }

    private void buildDmChat(final String str) {
        setLoading("Настраиваю частоту…");
        call(false, "dm?id=" + this.me.optString("id") + "&with=" + str, null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda1
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10865lambda$buildDmChat$41$rustalkertsSocialPage(str, reply);
            }
        });
    }

    /* renamed from: lambda$buildDmChat$41$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10865lambda$buildDmChat$41$rustalkertsSocialPage(final String str, ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            setError(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda475
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m10860lambda$buildDmChat$36$rustalkertsSocialPage(str);
                }
            });
            return;
        }
        JSONObject optJSONObject = reply.body.optJSONObject("peer");
        FrameLayout panel = panel();
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        SocialViews.Avatar avatar = new SocialViews.Avatar(this.ctx, 1, optJSONObject == null ? 1 : optJSONObject.optInt("portrait", 1));
        avatar.state = SocialViews.stateOf(optJSONObject);
        linearLayout2.addView(avatar, new LinearLayout.LayoutParams(px(38.0f), px(38.0f)));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        linearLayout3.addView(text(optJSONObject == null ? "Сталкер" : optJSONObject.optString("nick"), 15.0f, -1186094, true));
        int stateOf = SocialViews.stateOf(optJSONObject);
        linearLayout3.addView(text(stateOf == 2 ? "● в игре" : stateOf == 1 ? "● в лаунчере" : "не в сети", 10.5f, stateOf == 2 ? -9708437 : stateOf == 1 ? -2050987 : -7567756, false));
        linearLayout2.addView(linearLayout3, lpLeft(10));
        linearLayout2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda476
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10862lambda$buildDmChat$38$rustalkertsSocialPage(str, view);
            }
        });
        linearLayout.addView(linearLayout2);
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        this.dmList = linearLayout4;
        linearLayout4.setOrientation(1);
        this.dmList.setPadding(0, px(6.0f), 0, px(6.0f));
        this.dmScroll = scroll(this.dmList);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams.topMargin = px(6.0f);
        linearLayout.addView(this.dmScroll, layoutParams);
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        linearLayout5.setOrientation(0);
        linearLayout5.setGravity(16);
        final EditText field = field("Сообщение", "", 500, false);
        linearLayout5.addView(field, new LinearLayout.LayoutParams(0, px(44.0f), 1.0f));
        final SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Отправить", true);
        plate.textDp = 13.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda477
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10864lambda$buildDmChat$40$rustalkertsSocialPage(field, plate, str, view);
            }
        });
        linearLayout5.addView(plate, lpLeftSized(8, 130, 44));
        linearLayout.addView(linearLayout5);
        panel.addView(linearLayout);
        setScreen(panel);
        this.dmPeer = str;
        this.dmLast = 0L;
        JSONArray optJSONArray = reply.body.optJSONArray("list");
        if (optJSONArray == null || optJSONArray.length() == 0) {
            TextView text = text("Начните разговор — сообщение увидит только " + (optJSONObject == null ? "друг" : optJSONObject.optString("nick")), 12.0f, -7567756, false);
            text.setGravity(17);
            text.setPadding(px(10.0f), px(30.0f), px(10.0f), px(10.0f));
            text.setTag("empty");
            this.dmList.addView(text);
        } else {
            dmAppend(optJSONArray);
        }
        this.ui.postDelayed(this.dmPoll, 5000L);
        loadMe(true);
    }

    /* renamed from: lambda$buildDmChat$38$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10862lambda$buildDmChat$38$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda41
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10861lambda$buildDmChat$37$rustalkertsSocialPage(str);
            }
        });
    }

    /* renamed from: lambda$buildDmChat$40$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10864lambda$buildDmChat$40$rustalkertsSocialPage(final EditText editText, final SocialViews.Plate plate, String str, View view) {
        String trim = editText.getText().toString().trim();
        if (trim.isEmpty() || plate.busy) {
            return;
        }
        plate.busy = true;
        plate.invalidate();
        call(true, "dm", SocialApi.body("to", str, "text", trim), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda185
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10863lambda$buildDmChat$39$rustalkertsSocialPage(plate, editText, reply);
            }
        });
    }

    /* renamed from: lambda$buildDmChat$39$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10863lambda$buildDmChat$39$rustalkertsSocialPage(SocialViews.Plate plate, EditText editText, ShopApi.Reply reply) {
        plate.busy = false;
        plate.invalidate();
        if (reply == null) {
            toast("Нет связи с сервером", false);
            return;
        }
        if (!reply.ok()) {
            toast(SocialApi.error(reply), false);
            return;
        }
        editText.setText("");
        JSONArray jSONArray = new JSONArray();
        jSONArray.put(reply.body.optJSONObject("msg"));
        dmAppend(jSONArray);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void dmAppend(JSONArray jSONArray) {
        if (jSONArray == null || this.dmList == null) {
            return;
        }
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONObject optJSONObject = jSONArray.optJSONObject(i);
            if (optJSONObject != null && optJSONObject.optLong("id") > this.dmLast) {
                this.dmLast = optJSONObject.optLong("id");
                if (this.dmList.getChildCount() == 1 && "empty".equals(this.dmList.getChildAt(0).getTag())) {
                    this.dmList.removeAllViews();
                }
                final boolean optBoolean = optJSONObject.optBoolean("mine");
                LinearLayout linearLayout = new LinearLayout(this.ctx);
                linearLayout.setOrientation(1);
                linearLayout.setPadding(px(12.0f), px(7.0f), px(12.0f), px(6.0f));
                GradientDrawable gradientDrawable = new GradientDrawable();
                gradientDrawable.setColor(optBoolean ? -533059312 : -535292141);
                gradientDrawable.setStroke(px(1.0f), optBoolean ? -1997494988 : 871425746);
                gradientDrawable.setCornerRadius(px(10.0f));
                linearLayout.setBackground(gradientDrawable);
                TextView text = text(optJSONObject.optString("text"), 13.0f, -1186094, false);
                text.setTextIsSelectable(false);
                linearLayout.addView(text);
                TextView text2 = text(feedAgo(optJSONObject.optLong("at")), 9.5f, -7567756, false);
                text2.setGravity(optBoolean ? 8388613 : 8388611);
                linearLayout.addView(text2, new LinearLayout.LayoutParams(-1, -2));
                final long optLong = optJSONObject.optLong("id");
                linearLayout.setOnLongClickListener(new View.OnLongClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda450
                    @Override // android.view.View.OnLongClickListener
                    public final boolean onLongClick(View view) {
                        return SocialPage.this.m10979lambda$dmAppend$46$rustalkertsSocialPage(optBoolean, optLong, view);
                    }
                });
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
                layoutParams.gravity = optBoolean ? 8388613 : 8388611;
                layoutParams.topMargin = px(5.0f);
                if (optBoolean) {
                    layoutParams.leftMargin = px(60.0f);
                } else {
                    layoutParams.rightMargin = px(60.0f);
                }
                this.dmList.addView(linearLayout, layoutParams);
            }
        }
        ScrollView scrollView = this.dmScroll;
        if (scrollView != null) {
            scrollView.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda451
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m10980lambda$dmAppend$47$rustalkertsSocialPage();
                }
            });
        }
    }

    static /* synthetic */ void lambda$dmAppend$42(View view, ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            return;
        }
        view.setVisibility(8);
    }

    /* renamed from: lambda$dmAppend$43$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10977lambda$dmAppend$43$rustalkertsSocialPage(long j, final View view) {
        call(true, "dm", SocialApi.body("del", Long.valueOf(j)), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda262
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.lambda$dmAppend$42(view, reply);
            }
        });
    }

    /* renamed from: lambda$dmAppend$46$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ boolean m10979lambda$dmAppend$46$rustalkertsSocialPage(boolean z, final long j, final View view) {
        if (z) {
            confirm("Удалить сообщение?", "Удалить", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda461
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m10977lambda$dmAppend$43$rustalkertsSocialPage(j, view);
                }
            });
            return true;
        }
        confirm("Пожаловаться на сообщение? Оно скроется у обоих", "Пожаловаться", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda462
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10978lambda$dmAppend$45$rustalkertsSocialPage(j, view);
            }
        });
        return true;
    }

    static /* synthetic */ void lambda$dmAppend$44(View view, ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            return;
        }
        view.setVisibility(8);
    }

    /* renamed from: lambda$dmAppend$45$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10978lambda$dmAppend$45$rustalkertsSocialPage(long j, final View view) {
        call(true, "dm", SocialApi.body("report", Long.valueOf(j)), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda385
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.lambda$dmAppend$44(view, reply);
            }
        });
    }

    /* renamed from: lambda$dmAppend$47$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10980lambda$dmAppend$47$rustalkertsSocialPage() {
        this.dmScroll.fullScroll(130);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildHub() {
        this.tab = 0;
        if (this.zone == null) {
            setLoading("Сканирую Зону…");
        } else {
            renderHub();
        }
        loadZone(false);
        loadAir();
        if (this.airMine) {
            loadFeed();
        }
        if (this.facData == null || System.currentTimeMillis() - this.facAt > 120000) {
            loadFactions();
        }
        if (this.me != null) {
            loadSeasonLeague();
        }
        loadMpHq();
        loadLivePeek();
        if (this.terrData == null) {
            loadWars();
        }
    }

    private void loadLivePeek() {
        JSONObject jSONObject = this.me;
        if (jSONObject == null) {
            return;
        }
        call(false, "live?me=" + jSONObject.optString("id") + "&g=ts&peek=1", null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda294
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m11044lambda$loadLivePeek$48$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$loadLivePeek$48$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11044lambda$loadLivePeek$48$rustalkertsSocialPage(ShopApi.Reply reply) {
        int optInt;
        if (reply == null || !reply.ok() || (optInt = reply.body.optInt("alert")) == this.liveAlert) {
            return;
        }
        this.liveAlert = optInt;
        if (this.current != this.hubScreen || this.zone == null) {
            return;
        }
        renderHub();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void loadAir() {
        this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda512
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11034lambda$loadAir$50$rustalkertsSocialPage();
            }
        });
    }

    /* renamed from: lambda$loadAir$50$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11034lambda$loadAir$50$rustalkertsSocialPage() {
        final ShopApi.Reply reply;
        try {
            reply = SocialApi.get("air");
        } catch (Exception unused) {
            reply = null;
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda192
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11033lambda$loadAir$49$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$loadAir$49$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11033lambda$loadAir$49$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            return;
        }
        this.airData = reply.body.optJSONArray("list");
        if (this.current != this.hubScreen || this.zone == null) {
            return;
        }
        renderHub();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void renderHub() {
        int i;
        int i2;
        int i3;
        JSONArray optJSONArray = this.zone.optJSONArray("list");
        ArrayList arrayList = new ArrayList();
        if (optJSONArray != null) {
            for (int i4 = 0; i4 < optJSONArray.length(); i4++) {
                arrayList.add(optJSONArray.optJSONObject(i4));
            }
        }
        int i5 = this.ctx.getResources().getDisplayMetrics().widthPixels;
        float f = i5;
        int min = Math.min(px(290.0f), (int) (0.285f * f));
        int min2 = Math.min(px(240.0f), (int) (f * 0.26f));
        int px = px(6.0f);
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        if (this.hubMap == null) {
            HubViews.HubMap hubMap = new HubViews.HubMap(this.ctx);
            this.hubMap = hubMap;
            hubMap.listener = new HubViews.HubMap.Listener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda175
                @Override // ru.stalker.ts.HubViews.HubMap.Listener
                public final void onLevel(String str, String str2) {
                    SocialPage.this.m11177lambda$renderHub$51$rustalkertsSocialPage(str, str2);
                }
            };
        }
        if (this.hubMap.getParent() != null) {
            ((ViewGroup) this.hubMap.getParent()).removeView(this.hubMap);
        }
        this.hubMap.insetL = min;
        this.hubMap.insetR = min2;
        this.hubMap.game = null;
        this.hubMap.setPeople(arrayList);
        this.hubMap.setClans(zoneClans());
        JSONObject optJSONObject = this.zone.optJSONObject("emission");
        boolean z = optJSONObject != null && "active".equals(optJSONObject.optString("state"));
        this.hubMap.emission = z;
        this.hubMap.setOwners(null);
        frameLayout.addView(this.hubMap, new FrameLayout.LayoutParams(-1, -1));
        int optInt = this.zone.optInt("online");
        Iterator it = arrayList.iterator();
        int i6 = 0;
        while (true) {
            if (!it.hasNext()) {
                break;
            } else if (SocialViews.stateOf((JSONObject) it.next()) == 2) {
                i6++;
            }
        }
        TextView hubChip = hubChip("●  " + ShopPage.fmt(i6) + " В ИГРЕ · " + ShopPage.fmt(optInt) + " В СЕТИ", -8397946);
        hubChip.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda176
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11178lambda$renderHub$52$rustalkertsSocialPage(view);
            }
        });
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2, 8388691);
        int i7 = px * 2;
        int i8 = min + i7;
        layoutParams.leftMargin = i8;
        layoutParams.bottomMargin = px;
        this.hubMap.clanMode = hubClanMode;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.addView(hubChip);
        int i9 = 0;
        final TextView[] textViewArr = {hubChip("ИГРОКИ", -1186094), hubChip("КЛАНЫ", -1186094)};
        int i10 = 0;
        for (i = 2; i10 < i; i = 2) {
            final boolean z2 = i10 == 1;
            int i11 = i5;
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
            layoutParams2.leftMargin = i10 == 0 ? px : px(3.0f);
            linearLayout.addView(textViewArr[i10], layoutParams2);
            textViewArr[i10].setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda177
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11179lambda$renderHub$53$rustalkertsSocialPage(z2, textViewArr, view);
                }
            });
            i10++;
            i5 = i11;
        }
        int i12 = i5;
        paintSeg(textViewArr);
        frameLayout.addView(linearLayout, layoutParams);
        TextView hubChip2 = hubChip("ЛОКАЦИИ  ›", -13702);
        hubChip2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda178
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11180lambda$renderHub$54$rustalkertsSocialPage(view);
            }
        });
        FrameLayout.LayoutParams layoutParams3 = new FrameLayout.LayoutParams(-2, -2, 8388693);
        int i13 = i7 + min2;
        layoutParams3.rightMargin = i13;
        layoutParams3.bottomMargin = px;
        frameLayout.addView(hubChip2, layoutParams3);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(px(10.0f), px(4.0f), px(10.0f), px(5.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-670430712);
        gradientDrawable.setStroke(Math.max(1, px(1.0f)), 1441834292);
        gradientDrawable.setCornerRadius(px(8.0f));
        linearLayout2.setBackground(gradientDrawable);
        TextView text = text("ГДЕ СЕЙЧАС ИГРАЮТ  ›", 10.5f, -1186094, true);
        text.setLetterSpacing(0.12f);
        linearLayout2.addView(text);
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        String[][] strArr = {new String[]{"soc", "Тень"}, new String[]{"cop", "Зов"}, new String[]{"cs", "Небо"}, new String[]{"anomaly", "Anomaly"}, new String[]{"ns", "Солянка"}, new String[]{"ts", "True Stalker"}};
        int i14 = 0;
        while (i14 < TAB_CONTRACTS) {
            String[] strArr2 = strArr[i14];
            int length = spannableStringBuilder.length();
            spannableStringBuilder.append((CharSequence) "● ");
            spannableStringBuilder.setSpan(new ForegroundColorSpan(HubViews.gameColor(strArr2[i9])), length, spannableStringBuilder.length(), i9);
            spannableStringBuilder.append((CharSequence) strArr2[1].replace(' ', (char) 160)).append((CharSequence) "   ");
            i14++;
            optJSONObject = optJSONObject;
            strArr = strArr;
            i9 = 0;
        }
        JSONObject jSONObject = optJSONObject;
        TextView text2 = text("", 9.5f, -4607590, false);
        text2.setText(spannableStringBuilder);
        text2.setMaxWidth(Math.max(px(120.0f), (((i12 - min) - min2) - (px * 4)) - px(196.0f)));
        text2.setMaxLines(2);
        linearLayout2.addView(text2);
        linearLayout2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda179
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11181lambda$renderHub$55$rustalkertsSocialPage(view);
            }
        });
        pressable(linearLayout2);
        FrameLayout.LayoutParams layoutParams4 = new FrameLayout.LayoutParams(-2, -2, 8388659);
        layoutParams4.leftMargin = i8;
        layoutParams4.topMargin = px;
        frameLayout.addView(linearLayout2, layoutParams4);
        this.hubMap.keepTLw = px(205.0f);
        this.hubMap.keepTLh = px(46.0f) + px;
        this.hubMap.keepTRw = px(195.0f);
        this.hubMap.keepTRh = px(emissionChip(jSONObject) != null ? 142.0f : 108.0f) + px;
        this.hubMap.keepBh = px(42.0f);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        linearLayout3.setGravity(8388613);
        TextView hubChip3 = hubChip("ВОЙНА ГРУППИРОВОК  ›", -1186094);
        hubChip3.setCompoundDrawables(glyph(ru.stalker.soc.R.drawable.ts__sc_tg_war, -13702, 15), null, null, null);
        hubChip3.setCompoundDrawablePadding(px(6.0f));
        hubChip3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda180
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11182lambda$renderHub$56$rustalkertsSocialPage(view);
            }
        });
        linearLayout3.addView(hubChip3, new LinearLayout.LayoutParams(-2, -2));
        TextView hubChip4 = hubChip("ФОТО ЗОНЫ  ›", -1186094);
        hubChip4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda181
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11183lambda$renderHub$57$rustalkertsSocialPage(view);
            }
        });
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams5.topMargin = px(5.0f);
        linearLayout3.addView(hubChip4, layoutParams5);
        TextView hubChip5 = hubChip("ВОЙНА КЛАНОВ  ›", -1186094);
        hubChip5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda182
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11184lambda$renderHub$58$rustalkertsSocialPage(view);
            }
        });
        LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams6.topMargin = px(5.0f);
        linearLayout3.addView(hubChip5, layoutParams6);
        String emissionChip = emissionChip(jSONObject);
        if (emissionChip != null) {
            final TextView hubChip6 = hubChip(emissionChip, z ? -7976 : -30096);
            GradientDrawable gradientDrawable2 = new GradientDrawable();
            gradientDrawable2.setColor(z ? -392161272 : -668989434);
            gradientDrawable2.setStroke(Math.max(1, px(1.0f)), z ? -40896 : -1996533712);
            gradientDrawable2.setCornerRadius(px(15.0f));
            hubChip6.setBackground(gradientDrawable2);
            hubChip6.setCompoundDrawables(glyph(ru.stalker.soc.R.drawable.ts__sc_tg_emission, z ? -7976 : -30096, 15), null, null, null);
            hubChip6.setCompoundDrawablePadding(px(6.0f));
            hubChip6.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda183
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11185lambda$renderHub$59$rustalkertsSocialPage(view);
                }
            });
            if (z) {
                hubChip6.animate().alpha(0.7f).setDuration(700L).withEndAction(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda184
                    @Override // java.lang.Runnable
                    public final void run() {
                        hubChip6.animate().alpha(1.0f).setDuration(700L).start();
                    }
                }).start();
            }
            i2 = -2;
            LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-2, -2);
            layoutParams7.topMargin = px(5.0f);
            linearLayout3.addView(hubChip6, layoutParams7);
        } else {
            i2 = -2;
        }
        FrameLayout.LayoutParams layoutParams8 = new FrameLayout.LayoutParams(i2, i2, 8388661);
        layoutParams8.rightMargin = i13;
        layoutParams8.topMargin = px;
        frameLayout.addView(linearLayout3, layoutParams8);
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(1);
        linearLayout4.addView(hubLogo(), new LinearLayout.LayoutParams(-1, px(50.0f)));
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        linearLayout5.setOrientation(0);
        linearLayout5.addView(guideSquare(), new LinearLayout.LayoutParams(px(56.0f), -1));
        LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(0, -1, 1.0f);
        layoutParams9.leftMargin = px;
        linearLayout5.addView(liveStrip(), layoutParams9);
        LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(-1, px(50.0f));
        layoutParams10.topMargin = px;
        linearLayout4.addView(linearLayout5, layoutParams10);
        View legendCard = legendCard();
        if (legendCard != null) {
            JSONObject optJSONObject2 = this.zone.optJSONObject("legendDay");
            i3 = -1;
            LinearLayout.LayoutParams layoutParams11 = new LinearLayout.LayoutParams(-1, px(optJSONObject2 != null && optJSONObject2.optJSONArray("slots") != null && optJSONObject2.optJSONArray("slots").length() > 0 ? 106.0f : 80.0f));
            layoutParams11.topMargin = px;
            linearLayout4.addView(legendCard, layoutParams11);
        } else {
            i3 = -1;
        }
        LinearLayout.LayoutParams layoutParams12 = new LinearLayout.LayoutParams(i3, 0, 1.0f);
        layoutParams12.topMargin = px;
        linearLayout4.addView(hubAir(), layoutParams12);
        frameLayout.addView(linearLayout4, new FrameLayout.LayoutParams(min, i3, 8388611));
        frameLayout.addView(hubSide(), new FrameLayout.LayoutParams(min2, i3, 8388613));
        if (this.content.getChildCount() >= 1) {
            FrameLayout frameLayout2 = this.content;
            if (frameLayout2.getChildAt(frameLayout2.getChildCount() - 1).getTag() == HUB_TAG) {
                this.content.removeAllViews();
                this.content.addView(frameLayout, new FrameLayout.LayoutParams(-1, -1));
                frameLayout.setTag(HUB_TAG);
                this.top.setVisibility(8);
            }
        }
        this.airScroll = 0;
        setScreen(frameLayout);
        frameLayout.setTag(HUB_TAG);
        this.top.setVisibility(8);
    }

    /* renamed from: lambda$renderHub$51$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11177lambda$renderHub$51$rustalkertsSocialPage(String str, String str2) {
        this.zoneMapGame = null;
        this.zoneLevel = SocialViews.SectionMap.key(str, str2);
        go(this.zoneScreen);
    }

    /* renamed from: lambda$renderHub$52$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11178lambda$renderHub$52$rustalkertsSocialPage(View view) {
        this.zoneLevel = null;
        this.zoneChip = 0;
        go(this.zoneScreen);
    }

    /* renamed from: lambda$renderHub$53$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11179lambda$renderHub$53$rustalkertsSocialPage(boolean z, TextView[] textViewArr, View view) {
        hubClanMode = z;
        this.hubMap.clanMode = z;
        paintSeg(textViewArr);
        this.hubMap.invalidate();
    }

    /* renamed from: lambda$renderHub$54$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11180lambda$renderHub$54$rustalkertsSocialPage(View view) {
        this.zoneLevel = null;
        this.zoneChip = 5;
        go(this.zoneScreen);
    }

    /* renamed from: lambda$renderHub$55$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11181lambda$renderHub$55$rustalkertsSocialPage(View view) {
        this.zoneLevel = null;
        this.zoneChip = 0;
        go(this.zoneScreen);
    }

    /* renamed from: lambda$renderHub$56$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11182lambda$renderHub$56$rustalkertsSocialPage(View view) {
        go(this.warScreen);
    }

    /* renamed from: lambda$renderHub$57$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11183lambda$renderHub$57$rustalkertsSocialPage(View view) {
        go(this.photoScreen);
    }

    /* renamed from: lambda$renderHub$58$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11184lambda$renderHub$58$rustalkertsSocialPage(View view) {
        go(new SocialPage$$ExternalSyntheticLambda104(this));
    }

    /* renamed from: lambda$renderHub$59$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11185lambda$renderHub$59$rustalkertsSocialPage(View view) {
        go(this.emissionScreen);
    }

    private void paintSeg(TextView[] textViewArr) {
        int i = 0;
        while (i < textViewArr.length) {
            boolean z = (i == 1) == hubClanMode;
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(z ? -252664524 : -670430712);
            gradientDrawable.setStroke(Math.max(1, px(1.0f)), z ? -1006284 : 1441834292);
            gradientDrawable.setCornerRadius(px(15.0f));
            textViewArr[i].setBackground(gradientDrawable);
            textViewArr[i].setTextColor(z ? -16053495 : -1186094);
            i++;
        }
    }

    private TextView hubChip(String str, int i) {
        TextView text = text(str, 10.5f, i, true);
        text.setSingleLine(true);
        text.setLetterSpacing(0.12f);
        text.setPadding(px(13.0f), px(6.0f), px(13.0f), px(6.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-670430712);
        gradientDrawable.setStroke(Math.max(1, px(1.0f)), 1441834292);
        gradientDrawable.setCornerRadius(px(15.0f));
        text.setBackground(gradientDrawable);
        pressable(text);
        return text;
    }

    private View hubLogo() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setBackground(new HubViews.Panel(this.ctx, false));
        linearLayout.setPadding(px(6.0f), px(5.0f), px(10.0f), px(5.0f));
        TextView text = text("‹", 26.0f, -1186094, false);
        text.setGravity(17);
        text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda433
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11017lambda$hubLogo$61$rustalkertsSocialPage(view);
            }
        });
        pressable(text);
        linearLayout.addView(text, new LinearLayout.LayoutParams(px(30.0f), -1));
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_hub_logo));
        imageView.setScaleType(ImageView.ScaleType.FIT_START);
        imageView.setAdjustViewBounds(true);
        linearLayout.addView(imageView, new LinearLayout.LayoutParams(0, -1, 1.0f));
        if (this.me != null) {
            FrameLayout frameLayout = new FrameLayout(this.ctx);
            ImageView imageView2 = new ImageView(this.ctx);
            imageView2.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_tg_dm));
            imageView2.setColorFilter(this.top.dm > 0 ? -13702 : -4870502);
            frameLayout.addView(imageView2, new FrameLayout.LayoutParams(px(24.0f), px(24.0f), 17));
            if (this.top.dm > 0) {
                TextView text2 = text(this.top.dm > 99 ? "99+" : String.valueOf(this.top.dm), 9.5f, -1, true);
                text2.setGravity(17);
                text2.setPadding(px(4.0f), 0, px(4.0f), 0);
                GradientDrawable gradientDrawable = new GradientDrawable();
                gradientDrawable.setColor(-1748161);
                gradientDrawable.setCornerRadius(px(8.0f));
                text2.setBackground(gradientDrawable);
                frameLayout.addView(text2, new FrameLayout.LayoutParams(-2, px(15.0f), 8388661));
            }
            frameLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda434
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11019lambda$hubLogo$63$rustalkertsSocialPage(view);
                }
            });
            pressable(frameLayout);
            linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(px(36.0f), -1));
        }
        return linearLayout;
    }

    /* renamed from: lambda$hubLogo$61$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11017lambda$hubLogo$61$rustalkertsSocialPage(View view) {
        if (back()) {
            return;
        }
        this.host.close();
    }

    /* renamed from: lambda$hubLogo$62$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11018lambda$hubLogo$62$rustalkertsSocialPage() {
        m11159lambda$renderDossier$248$rustalkertsSocialPage(null);
    }

    /* renamed from: lambda$hubLogo$63$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11019lambda$hubLogo$63$rustalkertsSocialPage(View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda92
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11018lambda$hubLogo$62$rustalkertsSocialPage();
            }
        });
    }

    private View hubAir() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(new HubViews.Panel(this.ctx, false));
        linearLayout.setPadding(px(10.0f), px(8.0f), px(10.0f), px(6.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        final TextView text = text("●", 12.0f, -1006284, true);
        text.animate().alpha(0.2f).setDuration(900L).withEndAction(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda238
            @Override // java.lang.Runnable
            public final void run() {
                text.animate().alpha(1.0f).setDuration(900L).start();
            }
        }).start();
        linearLayout2.addView(text);
        TextView text2 = text("ЭФИР", 15.0f, -1006284, true);
        text2.setLetterSpacing(0.22f);
        linearLayout2.addView(text2, lpLeft(TAB_CONTRACTS));
        linearLayout2.addView(new View(this.ctx), new LinearLayout.LayoutParams(0, 1, 1.0f));
        linearLayout2.addView(airTab("ЗОНА", !this.airMine, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda239
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11012lambda$hubAir$65$rustalkertsSocialPage();
            }
        }));
        if (this.me != null) {
            linearLayout2.addView(airTab("СВОИ", this.airMine, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda240
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11013lambda$hubAir$66$rustalkertsSocialPage();
                }
            }), lpLeft(10));
        }
        linearLayout.addView(linearLayout2);
        View view = new View(this.ctx);
        view.setBackgroundColor(652795072);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, Math.max(1, px(1.0f)));
        layoutParams.topMargin = px(6.0f);
        linearLayout.addView(view, layoutParams);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        JSONArray jSONArray = this.airMine ? this.feedData : this.airData;
        if (jSONArray == null) {
            linearLayout3.addView(empty("Ловлю эфир…"));
        } else if (jSONArray.length() == 0) {
            linearLayout3.addView(empty(this.airMine ? "Здесь появятся события друзей и клана" : "В эфире тишина"));
        } else {
            for (int i = 0; i < jSONArray.length(); i++) {
                JSONObject optJSONObject = jSONArray.optJSONObject(i);
                if (optJSONObject != null) {
                    linearLayout3.addView(airRow(optJSONObject, this.airMine ? feedText(optJSONObject) : optJSONObject.optString("text")));
                }
            }
        }
        final ScrollView scroll = scroll(linearLayout3);
        scroll.setVerticalScrollBarEnabled(false);
        scroll.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda241
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11014lambda$hubAir$67$rustalkertsSocialPage(scroll);
            }
        });
        scroll.getViewTreeObserver().addOnScrollChangedListener(new ViewTreeObserver.OnScrollChangedListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda242
            @Override // android.view.ViewTreeObserver.OnScrollChangedListener
            public final void onScrollChanged() {
                SocialPage.this.m11015lambda$hubAir$68$rustalkertsSocialPage(scroll);
            }
        });
        linearLayout.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        return linearLayout;
    }

    /* renamed from: lambda$hubAir$65$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11012lambda$hubAir$65$rustalkertsSocialPage() {
        this.airMine = false;
        this.airScroll = 0;
        renderHub();
    }

    /* renamed from: lambda$hubAir$66$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11013lambda$hubAir$66$rustalkertsSocialPage() {
        this.airMine = true;
        this.airScroll = 0;
        loadFeed();
        renderHub();
    }

    /* renamed from: lambda$hubAir$67$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11014lambda$hubAir$67$rustalkertsSocialPage(ScrollView scrollView) {
        scrollView.scrollTo(0, this.airScroll);
    }

    /* renamed from: lambda$hubAir$68$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11015lambda$hubAir$68$rustalkertsSocialPage(ScrollView scrollView) {
        this.airScroll = scrollView.getScrollY();
    }

    private TextView airTab(String str, boolean z, final Runnable runnable) {
        TextView text = text(str, 10.5f, z ? -13702 : -7567756, true);
        text.setLetterSpacing(0.16f);
        text.setPadding(px(2.0f), px(4.0f), px(2.0f), px(4.0f));
        if (z) {
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(0);
            text.setBackground(new LayerDrawable(new Drawable[]{gradientDrawable}) { // from class: ru.stalker.ts.SocialPage.5
                final Paint p = new Paint();

                @Override // android.graphics.drawable.LayerDrawable, android.graphics.drawable.Drawable
                public void draw(Canvas canvas) {
                    this.p.setColor(-1006284);
                    Rect bounds = getBounds();
                    canvas.drawRect(bounds.left, bounds.bottom - SocialPage.this.px(2.0f), bounds.right, bounds.bottom, this.p);
                }
            });
        }
        text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda133
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        return text;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private View airRow(JSONObject jSONObject, String str) {
        int i;
        Bitmap bitmap;
        int i2;
        Bitmap bitmap2;
        boolean z;
        String feedAgo;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(0, px(6.0f), 0, px(6.0f));
        String optString = jSONObject.optString("kind");
        String optString2 = jSONObject.optString("level", "");
        boolean z2 = "faction_sector".equals(optString) || "emission".equals(optString) || str.startsWith("клан ") || str.startsWith("clan ");
        Bitmap bmp = "emission".equals(optString) ? SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_emission_bg) : HubViews.locArt(this.ctx, optString2);
        long optLong = "photo".equals(optString) ? jSONObject.optLong("photo") : 0L;
        if (optLong > 0) {
            i = 0;
            if (this.photoCache.get(optLong + "t") != null) {
                bmp = this.photoCache.get(optLong + "t");
            }
        } else {
            i = 0;
        }
        if ("rank".equals(optString)) {
            int i3 = i;
            int i4 = i3;
            while (i3 < SocialArt.RANK_NAMES.length) {
                if (str.contains(SocialArt.RANK_NAMES[i3])) {
                    i4 = i3;
                }
                i3++;
            }
            int i5 = i4 + 1;
            i2 = 1;
            bitmap = bmp;
            bitmap2 = SocialArt.res(this.ctx, "sc_rk" + i5);
        } else {
            bitmap = bmp;
            i2 = 1;
            String[][] strArr = AIR_ICONS;
            int length = strArr.length;
            int i6 = i;
            Bitmap bitmap3 = null;
            while (i6 < length) {
                String[] strArr2 = strArr[i6];
                String[][] strArr3 = strArr;
                if (strArr2[i].equals(optString)) {
                    bitmap3 = SocialArt.res(this.ctx, strArr2[1]);
                }
                i6++;
                strArr = strArr3;
            }
            bitmap2 = bitmap3;
        }
        final Bitmap avatar = z2 ? null : SocialArt.avatar(this.ctx, jSONObject.optInt("portrait", i2));
        final Bitmap bitmap4 = bitmap2;
        final long j = optLong;
        final Bitmap bitmap5 = bitmap;
        linearLayout.addView(new View(this.ctx) { // from class: ru.stalker.ts.SocialPage.6
            final Paint p = new Paint(3);
            final RectF rr = new RectF();
            final Path clip = new Path();

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                float width = getWidth();
                float height = getHeight();
                float px = SocialPage.this.px(4.0f);
                this.clip.reset();
                this.clip.addRoundRect(0.0f, 0.0f, width, height, px, px, Path.Direction.CW);
                canvas.save();
                canvas.clipPath(this.clip);
                this.p.setColor(-15330033);
                canvas.drawRect(0.0f, 0.0f, width, height, this.p);
                this.p.setColor(-1);
                if (bitmap5 != null) {
                    float max = Math.max(width / r1.getWidth(), height / bitmap5.getHeight());
                    float width2 = bitmap5.getWidth() * max;
                    float height2 = bitmap5.getHeight() * max;
                    this.rr.set((width - width2) / 2.0f, (height - height2) / 2.0f, (width2 + width) / 2.0f, (height2 + height) / 2.0f);
                    canvas.drawBitmap(bitmap5, (Rect) null, this.rr, this.p);
                } else if (bitmap4 != null) {
                    float f = width / 2.0f;
                    float f2 = height * 0.42f;
                    this.rr.set((f - f2) - SocialPage.this.px(6.0f), 0.08f * height, (f + f2) - SocialPage.this.px(6.0f), 0.92f * height);
                    SocialArt.fit(canvas, bitmap4, this.rr, this.p);
                }
                canvas.restore();
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(Math.max(1, SocialPage.this.px(1.0f)));
                this.p.setColor(872415231);
                canvas.drawRoundRect(SocialPage.this.px(0.5f), SocialPage.this.px(0.5f), width - SocialPage.this.px(0.5f), height - SocialPage.this.px(0.5f), px, px, this.p);
                this.p.setStyle(Paint.Style.FILL);
                if (avatar == null) {
                    return;
                }
                float f3 = height * 0.62f;
                this.rr.set((width - f3) - SocialPage.this.px(1.0f), (height - f3) - SocialPage.this.px(1.0f), width - SocialPage.this.px(1.0f), height - SocialPage.this.px(1.0f));
                this.p.setColor(-16053495);
                canvas.drawCircle(this.rr.centerX(), this.rr.centerY(), (f3 / 2.0f) + SocialPage.this.px(1.5f), this.p);
                this.p.setColor(-1);
                SocialViews.drawCircleBitmap(canvas, avatar, this.rr, this.p);
            }
        }, new LinearLayout.LayoutParams(px(58.0f), px(40.0f)));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        spannableStringBuilder.append((CharSequence) HHMM.format(new Date(jSONObject.optLong("at")))).append((CharSequence) "  ");
        int i7 = i;
        spannableStringBuilder.setSpan(new ForegroundColorSpan(-1006284), i7, spannableStringBuilder.length(), i7);
        int length2 = spannableStringBuilder.length();
        if (z2) {
            spannableStringBuilder.append((CharSequence) str);
            spannableStringBuilder.setSpan(new StyleSpan(1), length2, spannableStringBuilder.length(), i7);
            z = i7;
        } else {
            spannableStringBuilder.append((CharSequence) (jSONObject.optBoolean("self") ? "Вы" : jSONObject.optString("nick")));
            z = 0;
            spannableStringBuilder.setSpan(new ForegroundColorSpan(HubViews.nickColor(jSONObject, -13702)), length2, spannableStringBuilder.length(), 0);
            spannableStringBuilder.setSpan(new StyleSpan(1), length2, spannableStringBuilder.length(), 0);
            spannableStringBuilder.append((CharSequence) " ").append((CharSequence) str);
        }
        TextView text = text("", 11.5f, -2304574, z);
        text.setText(spannableStringBuilder);
        text.setMaxLines(2);
        text.setLineSpacing(0.0f, 0.95f);
        text.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(text);
        String optString3 = jSONObject.optString("game", "");
        if (!optString3.isEmpty()) {
            feedAgo = gameName(optString3);
            if (!optString2.isEmpty()) {
                String sectionOf = SocialViews.SectionMap.sectionOf(optString3, optString2);
                String nameOf = SocialViews.SectionMap.nameOf(sectionOf);
                if (!nameOf.equals(sectionOf)) {
                    feedAgo = feedAgo + " · " + nameOf;
                }
            }
        } else {
            feedAgo = feedAgo(jSONObject.optLong("at"));
        }
        TextView text2 = text(feedAgo, 9.5f, -7567756, false);
        text2.setSingleLine(true);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(text2);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.leftMargin = px(8.0f);
        linearLayout.addView(linearLayout2, layoutParams);
        final String optString4 = jSONObject.optString("profile");
        if ("faction_sector".equals(optString)) {
            linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda486
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10832lambda$airRow$70$rustalkertsSocialPage(view);
                }
            });
            pressable(linearLayout);
        } else if ("emission".equals(optString)) {
            linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda487
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10833lambda$airRow$71$rustalkertsSocialPage(view);
                }
            });
            pressable(linearLayout);
        } else if (optLong > 0) {
            linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda488
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10834lambda$airRow$72$rustalkertsSocialPage(view);
                }
            });
            pressable(linearLayout);
            if (this.photoCache.get(j + "t") == null) {
                this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda489
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m10836lambda$airRow$74$rustalkertsSocialPage(j);
                    }
                });
            }
        } else if (!optString4.isEmpty()) {
            linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda490
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10838lambda$airRow$76$rustalkertsSocialPage(optString4, view);
                }
            });
            pressable(linearLayout);
        }
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        linearLayout3.addView(linearLayout);
        View view = new View(this.ctx);
        view.setBackgroundColor(451468480);
        linearLayout3.addView(view, new LinearLayout.LayoutParams(-1, Math.max(1, px(1.0f))));
        return linearLayout3;
    }

    /* renamed from: lambda$airRow$70$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10832lambda$airRow$70$rustalkertsSocialPage(View view) {
        go(this.warScreen);
    }

    /* renamed from: lambda$airRow$71$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10833lambda$airRow$71$rustalkertsSocialPage(View view) {
        go(this.emissionScreen);
    }

    /* renamed from: lambda$airRow$72$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10834lambda$airRow$72$rustalkertsSocialPage(View view) {
        this.photoMine = false;
        this.photoData = null;
        go(this.photoScreen);
    }

    /* renamed from: lambda$airRow$74$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10836lambda$airRow$74$rustalkertsSocialPage(final long j) {
        byte[] bytes = SocialApi.bytes("photos/file?id=" + j + "&size=thumb");
        final Bitmap decodeByteArray = bytes == null ? null : BitmapFactory.decodeByteArray(bytes, 0, bytes.length);
        if (decodeByteArray != null) {
            this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda85
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m10835lambda$airRow$73$rustalkertsSocialPage(j, decodeByteArray);
                }
            });
        }
    }

    /* renamed from: lambda$airRow$73$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10835lambda$airRow$73$rustalkertsSocialPage(long j, Bitmap bitmap) {
        this.photoCache.put(j + "t", bitmap);
        if (this.current != this.hubScreen || this.zone == null) {
            return;
        }
        renderHub();
    }

    /* renamed from: lambda$airRow$76$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10838lambda$airRow$76$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda205
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10837lambda$airRow$75$rustalkertsSocialPage(str);
            }
        });
    }

    private View hubSide() {
        int i;
        long optLong;
        long levelStart;
        long levelStart2;
        String str;
        String str2;
        String str3;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setBackground(new HubViews.Panel(this.ctx, false));
        JSONObject jSONObject = this.me;
        if (jSONObject != null) {
            int max = Math.max(1, jSONObject.optInt("level", 1));
            LinearLayout linearLayout2 = new LinearLayout(this.ctx);
            linearLayout2.setOrientation(1);
            linearLayout2.setPadding(px(10.0f), px(9.0f), px(10.0f), px(9.0f));
            LinearLayout linearLayout3 = new LinearLayout(this.ctx);
            linearLayout3.setOrientation(0);
            linearLayout3.setGravity(16);
            linearLayout3.addView(SocialViews.avatarOf(this.ctx, 1, this.me), new LinearLayout.LayoutParams(px(42.0f), px(42.0f)));
            LinearLayout linearLayout4 = new LinearLayout(this.ctx);
            linearLayout4.setOrientation(1);
            TextView text = text(this.me.optString("nick"), 14.5f, -1186094, true);
            text.setSingleLine(true);
            text.setEllipsize(TextUtils.TruncateAt.END);
            text.setTextColor(HubViews.nickColor(this.me, -1186094));
            linearLayout4.addView(text);
            String titleOf = HubViews.titleOf(this.me);
            if (titleOf == null) {
                titleOf = "Ур. " + max + " · " + SocialArt.RANK_NAMES[SocialArt.rankIdx(max)];
            }
            TextView text2 = text(titleOf.toUpperCase(SocialViews.RU), 9.5f, -1006284, true);
            text2.setLetterSpacing(0.12f);
            text2.setSingleLine(true);
            text2.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout4.addView(text2);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams.leftMargin = px(9.0f);
            linearLayout3.addView(linearLayout4, layoutParams);
            linearLayout2.addView(linearLayout3);
            linearLayout2.addView(new View(this.ctx), new LinearLayout.LayoutParams(1, 0, 1.0f));
            JSONObject jSONObject2 = this.seasonData;
            if (jSONObject2 != null) {
                int max2 = Math.max(1, jSONObject2.optInt("perLevel", 300));
                int optInt = this.seasonData.optInt("level");
                optLong = this.seasonData.optLong("xp");
                long j = max2;
                levelStart = optInt * j;
                levelStart2 = optInt >= 50 ? levelStart : j + levelStart;
                str = this.seasonData.optString("name", "Сезон") + " · уровень " + optInt;
            } else {
                optLong = this.me.optLong("xp");
                levelStart = HubViews.LevelRing.levelStart(max);
                levelStart2 = max >= 100 ? levelStart : HubViews.LevelRing.levelStart(max + 1);
                str = "Уровень " + max;
            }
            LinearLayout linearLayout5 = new LinearLayout(this.ctx);
            linearLayout5.setOrientation(1);
            LinearLayout linearLayout6 = new LinearLayout(this.ctx);
            linearLayout6.setOrientation(0);
            linearLayout6.setGravity(80);
            long j2 = optLong;
            TextView text3 = text(str.toUpperCase(SocialViews.RU), 9.5f, -1186094, true);
            text3.setLetterSpacing(0.08f);
            text3.setSingleLine(true);
            text3.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout6.addView(text3, new LinearLayout.LayoutParams(0, -2, 1.0f));
            if (levelStart2 <= levelStart) {
                str2 = "МАКС.";
            } else {
                str2 = ShopPage.fmt(j2 - levelStart) + " / " + ShopPage.fmt(levelStart2 - levelStart);
            }
            int i2 = -4607590;
            linearLayout6.addView(text(str2, 9.5f, -4607590, true), lpLeft(TAB_CONTRACTS));
            linearLayout5.addView(linearLayout6);
            final float max3 = levelStart2 > levelStart ? Math.max(0.0f, Math.min(1.0f, (j2 - levelStart) / (levelStart2 - levelStart))) : 1.0f;
            View view = new View(this.ctx) { // from class: ru.stalker.ts.SocialPage.7
                final Paint bp = new Paint(1);

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    float width = getWidth();
                    float height = getHeight();
                    this.bp.setColor(872415231);
                    float f = height / 2.0f;
                    canvas.drawRoundRect(0.0f, 0.0f, width, height, f, f, this.bp);
                    this.bp.setColor(-8397946);
                    canvas.drawRoundRect(0.0f, 0.0f, Math.max(height, width * max3), height, f, f, this.bp);
                }
            };
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, px(6.0f));
            layoutParams2.topMargin = px(4.0f);
            linearLayout5.addView(view, layoutParams2);
            if (this.seasonData != null) {
                linearLayout5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda316
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view2) {
                        SocialPage.this.m11020lambda$hubSide$77$rustalkertsSocialPage(view2);
                    }
                });
                pressable(linearLayout5);
            }
            linearLayout2.addView(linearLayout5);
            frameLayout.addView(linearLayout2, new FrameLayout.LayoutParams(-1, -1));
            frameLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda317
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    SocialPage.this.m11021lambda$hubSide$78$rustalkertsSocialPage(view2);
                }
            });
            pressable(frameLayout);
            linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(-1, px(98.0f)));
            if (this.leagueData != null) {
                LinearLayout linearLayout7 = new LinearLayout(this.ctx);
                linearLayout7.setOrientation(0);
                linearLayout7.setGravity(16);
                linearLayout7.setBackground(new HubViews.Panel(this.ctx, false));
                linearLayout7.setPadding(px(10.0f), px(5.0f), px(6.0f), px(5.0f));
                LinearLayout linearLayout8 = new LinearLayout(this.ctx);
                linearLayout8.setOrientation(1);
                TextView text4 = text(("Лига «" + this.leagueData.optString("tierName") + "»").toUpperCase(SocialViews.RU), 10.5f, -1186094, true);
                text4.setLetterSpacing(0.08f);
                text4.setSingleLine(true);
                text4.setEllipsize(TextUtils.TruncateAt.END);
                linearLayout8.addView(text4);
                int leaguePlace = leaguePlace();
                JSONArray optJSONArray = this.leagueData.optJSONArray("group");
                int length = optJSONArray == null ? 0 : optJSONArray.length();
                int optInt2 = this.leagueData.optInt("up", TAB_COOP);
                int optInt3 = this.leagueData.optInt("tier");
                if (leaguePlace <= 0) {
                    str3 = "Сыграйте — и сядете к костру";
                } else if (leaguePlace <= optInt2 && optInt3 < 5) {
                    str3 = leaguePlace + " место из " + length + " · идёте на подъём";
                    i2 = -8397946;
                } else if (leaguePlace > optInt2 && optJSONArray != null) {
                    str3 = leaguePlace + " место · до " + optInt2 + "-го — " + ShopPage.fmt(Math.max(1L, (optJSONArray.optJSONObject(optInt2 - 1).optLong("xp") - optJSONArray.optJSONObject(leaguePlace - 1).optLong("xp")) + 1)) + " оп.";
                } else {
                    str3 = leaguePlace + " место из " + length;
                }
                TextView text5 = text(str3, 9.5f, i2, leaguePlace > 0 && leaguePlace <= optInt2);
                fitLine(text5, 7.0f);
                text5.setPadding(0, px(1.0f), 0, 0);
                linearLayout8.addView(text5);
                linearLayout7.addView(linearLayout8, new LinearLayout.LayoutParams(0, -2, 1.0f));
                View prizeChip = prizeChip();
                if (prizeChip != null) {
                    linearLayout7.addView(prizeChip, lpLeft(TAB_CONTRACTS));
                }
                linearLayout7.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda318
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view2) {
                        SocialPage.this.m11022lambda$hubSide$79$rustalkertsSocialPage(view2);
                    }
                });
                pressable(linearLayout7);
                LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, px(46.0f));
                layoutParams3.topMargin = px(6.0f);
                linearLayout.addView(linearLayout7, layoutParams3);
            }
            i = -1;
        } else {
            ImageView imageView = new ImageView(this.ctx);
            imageView.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_join_bg));
            imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
            FrameLayout.LayoutParams layoutParams4 = new FrameLayout.LayoutParams(-1, -1);
            layoutParams4.setMargins(px(1.0f), px(1.0f), px(1.0f), px(1.0f));
            frameLayout.addView(imageView, layoutParams4);
            View view2 = new View(this.ctx);
            view2.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{1073741824, -402126841}));
            frameLayout.addView(view2, layoutParams4);
            LinearLayout linearLayout9 = new LinearLayout(this.ctx);
            linearLayout9.setOrientation(1);
            linearLayout9.setGravity(80);
            linearLayout9.setPadding(px(12.0f), px(8.0f), px(12.0f), px(10.0f));
            TextView text6 = text("ВАС ЕЩЁ НЕТ В ЗОНЕ", 12.5f, -13702, true);
            text6.setLetterSpacing(0.1f);
            linearLayout9.addView(text6);
            linearLayout9.addView(text("Уровень, медали, друзья, кланы — одним касанием", 10.5f, -2304574, false));
            frameLayout.addView(linearLayout9, layoutParams4);
            frameLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda319
                @Override // android.view.View.OnClickListener
                public final void onClick(View view3) {
                    SocialPage.this.m11023lambda$hubSide$80$rustalkertsSocialPage(view3);
                }
            });
            pressable(frameLayout);
            i = -1;
            linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(-1, px(112.0f)));
        }
        View hubContract = hubContract();
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(i, 0, 1.0f);
        layoutParams5.topMargin = px(6.0f);
        if (hubContract == null) {
            hubContract = hubTeaser();
        }
        linearLayout.addView(hubContract, layoutParams5);
        View battleStrip = this.me != null ? battleStrip(true) : null;
        if (battleStrip != null) {
            LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, px(58.0f));
            layoutParams6.topMargin = px(6.0f);
            linearLayout.addView(battleStrip, layoutParams6);
            return linearLayout;
        }
        LinearLayout linearLayout10 = new LinearLayout(this.ctx);
        linearLayout10.setOrientation(0);
        linearLayout10.setGravity(17);
        linearLayout10.setBackground(new HubViews.Panel(this.ctx, true, -266069493, -183366394));
        ImageView imageView2 = new ImageView(this.ctx);
        imageView2.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_tg_squad));
        imageView2.setColorFilter(-13702);
        linearLayout10.addView(imageView2, new LinearLayout.LayoutParams(px(20.0f), px(20.0f)));
        TextView text7 = text("СОБРАТЬ ОТРЯД", 12.5f, -13702, true);
        text7.setLetterSpacing(0.16f);
        linearLayout10.addView(text7, lpLeft(8));
        linearLayout10.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda320
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                SocialPage.this.m11024lambda$hubSide$81$rustalkertsSocialPage(view3);
            }
        });
        pressable(linearLayout10);
        LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, px(38.0f));
        layoutParams7.topMargin = px(6.0f);
        linearLayout.addView(linearLayout10, layoutParams7);
        return linearLayout;
    }

    /* renamed from: lambda$hubSide$77$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11020lambda$hubSide$77$rustalkertsSocialPage(View view) {
        go(this.seasonHub);
    }

    /* renamed from: lambda$hubSide$78$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11021lambda$hubSide$78$rustalkertsSocialPage(View view) {
        m11078lambda$new$0$rustalkertsSocialPage(1);
    }

    /* renamed from: lambda$hubSide$79$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11022lambda$hubSide$79$rustalkertsSocialPage(View view) {
        go(this.leagueScreen);
    }

    /* renamed from: lambda$hubSide$80$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11023lambda$hubSide$80$rustalkertsSocialPage(View view) {
        go(new SocialPage$$ExternalSyntheticLambda37(this));
    }

    /* renamed from: lambda$hubSide$81$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11024lambda$hubSide$81$rustalkertsSocialPage(View view) {
        m11078lambda$new$0$rustalkertsSocialPage(TAB_COOP);
    }

    private View battleStrip(boolean z) {
        JSONObject jSONObject = this.mpHq;
        JSONObject optJSONObject = (jSONObject == null || jSONObject.optJSONObject("me") == null) ? this.me : this.mpHq.optJSONObject("me");
        JSONObject optJSONObject2 = optJSONObject == null ? null : optJSONObject.optJSONObject("mp");
        if (optJSONObject2 == null || uiPrefs().getBoolean("mp_strip_hidden", false)) {
            return null;
        }
        MpHq.BattleStrip battleStrip = new MpHq.BattleStrip(this.ctx);
        battleStrip.mp = optJSONObject2;
        battleStrip.cta = "В БОЙ  ›";
        JSONObject jSONObject2 = this.mpHq;
        battleStrip.fighting = jSONObject2 != null ? jSONObject2.optInt("fighting") : -1;
        JSONObject jSONObject3 = this.mpHq;
        JSONObject optJSONObject3 = jSONObject3 != null ? jSONObject3.optJSONObject("myWeek") : null;
        if (optJSONObject3 != null && optJSONObject2.optInt("matches") > 0) {
            battleStrip.sub = "НЕДЕЛЯ: #" + optJSONObject3.optInt("place") + " · ПОБЕД " + optJSONObject2.optInt("wins") + " · У/С " + MpHq.kd(optJSONObject2.optLong("kills"), optJSONObject2.optLong("deaths"));
        }
        battleStrip.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda421
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10839lambda$battleStrip$82$rustalkertsSocialPage(view);
            }
        });
        pressable(battleStrip);
        final FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.addView(battleStrip, new FrameLayout.LayoutParams(-1, -1));
        TextView text = text("✕", 13.0f, -857942590, true);
        text.setGravity(17);
        text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda422
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10840lambda$battleStrip$83$rustalkertsSocialPage(frameLayout, view);
            }
        });
        frameLayout.addView(text, new FrameLayout.LayoutParams(px(26.0f), px(26.0f), 8388661));
        return frameLayout;
    }

    /* renamed from: lambda$battleStrip$82$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10839lambda$battleStrip$82$rustalkertsSocialPage(View view) {
        this.host.openBattles();
    }

    /* renamed from: lambda$battleStrip$83$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10840lambda$battleStrip$83$rustalkertsSocialPage(FrameLayout frameLayout, View view) {
        uiPrefs().edit().putBoolean("mp_strip_hidden", true).apply();
        Toast.makeText(this.ctx, "Полоса сетевых боёв скрыта. Бои — во вкладке «Топ» и в «Сетевой игре»", 1).show();
        if (this.current == this.hubScreen) {
            renderHub();
        } else {
            frameLayout.setVisibility(8);
        }
    }

    private View hubTeaser() {
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setBackground(new HubViews.Panel(this.ctx, false));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(px(10.0f), px(8.0f), px(10.0f), px(8.0f));
        linearLayout.addView(hubHead("КОНТРАКТЫ ЗОНЫ", null));
        linearLayout.addView(hubArt(), hubArtLp());
        TextView text = text(this.me == null ? "Каждый день — новые задания на опыт и жетоны. Создайте сталкера, чтобы брать их" : "Каждый день — новые задания на опыт и жетоны", 11.0f, -2304574, false);
        text.setPadding(0, px(6.0f), 0, 0);
        linearLayout.addView(text);
        frameLayout.addView(linearLayout);
        frameLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda446
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11025lambda$hubTeaser$84$rustalkertsSocialPage(view);
            }
        });
        pressable(frameLayout);
        return frameLayout;
    }

    /* renamed from: lambda$hubTeaser$84$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11025lambda$hubTeaser$84$rustalkertsSocialPage(View view) {
        m11078lambda$new$0$rustalkertsSocialPage(TAB_CONTRACTS);
    }

    private View hubHead(String str, String str2) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_tg_contracts));
        imageView.setColorFilter(-1006284);
        linearLayout.addView(imageView, new LinearLayout.LayoutParams(px(16.0f), px(16.0f)));
        TextView text = text(str, 12.0f, -1006284, true);
        text.setLetterSpacing(0.16f);
        linearLayout.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
        ((LinearLayout.LayoutParams) text.getLayoutParams()).leftMargin = px(6.0f);
        if (str2 != null) {
            linearLayout.addView(text(str2, 11.0f, -6515068, true));
        }
        return linearLayout;
    }

    private View hubArt() {
        ImageView imageView = new ImageView(this.ctx) { // from class: ru.stalker.ts.SocialPage.8
            final Path clip = new Path();

            @Override // android.widget.ImageView, android.view.View
            protected void onDraw(Canvas canvas) {
                this.clip.reset();
                this.clip.addRoundRect(0.0f, 0.0f, getWidth(), getHeight(), SocialPage.this.px(4.0f), SocialPage.this.px(4.0f), Path.Direction.CW);
                canvas.save();
                canvas.clipPath(this.clip);
                super.onDraw(canvas);
                canvas.restore();
            }
        };
        imageView.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_hub_order));
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        return imageView;
    }

    private LinearLayout.LayoutParams hubArtLp() {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams.topMargin = px(6.0f);
        return layoutParams;
    }

    private View hubContract() {
        JSONObject jSONObject;
        JSONArray optJSONArray;
        JSONObject jSONObject2 = null;
        if (this.me == null || (jSONObject = this.hubCon) == null || (optJSONArray = jSONObject.optJSONArray("daily")) == null || optJSONArray.length() == 0) {
            return null;
        }
        int i = 0;
        for (int i2 = 0; i2 < optJSONArray.length(); i2++) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i2);
            if (optJSONObject.optBoolean("done")) {
                i++;
            }
            if (jSONObject2 == null && optJSONObject.optBoolean("done") && !optJSONObject.optBoolean("claimed")) {
                jSONObject2 = optJSONObject;
            }
        }
        if (jSONObject2 == null) {
            for (int i3 = 0; i3 < optJSONArray.length() && jSONObject2 == null; i3++) {
                if (!optJSONArray.optJSONObject(i3).optBoolean("done")) {
                    jSONObject2 = optJSONArray.optJSONObject(i3);
                }
            }
        }
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setBackground(new HubViews.Panel(this.ctx, false));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(px(10.0f), px(8.0f), px(10.0f), px(8.0f));
        linearLayout.addView(hubHead("КОНТРАКТ ДНЯ", i + " / " + optJSONArray.length()));
        linearLayout.addView(hubArt(), hubArtLp());
        if (jSONObject2 == null) {
            TextView text = text("Все контракты дня закрыты", 13.0f, -1186094, true);
            text.setPadding(0, px(5.0f), 0, 0);
            linearLayout.addView(text);
            linearLayout.addView(text("Новые — завтра. Загляните в недельные", 10.5f, -6515068, false));
        } else {
            TextView text2 = text(jSONObject2.optString("title"), 13.0f, -1186094, true);
            text2.setSingleLine(true);
            text2.setEllipsize(TextUtils.TruncateAt.END);
            text2.setPadding(0, px(5.0f), 0, 0);
            linearLayout.addView(text2);
            int max = Math.max(1, jSONObject2.optInt("goal", 1));
            int min = Math.min(max, jSONObject2.optInt("value"));
            boolean z = jSONObject2.optBoolean("done") && !jSONObject2.optBoolean("claimed");
            final float f = min / max;
            LinearLayout linearLayout2 = new LinearLayout(this.ctx);
            linearLayout2.setOrientation(0);
            linearLayout2.setGravity(16);
            linearLayout2.addView(new View(this.ctx) { // from class: ru.stalker.ts.SocialPage.9
                final Paint p = new Paint(1);

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    float width = getWidth();
                    float height = getHeight();
                    this.p.setShader(null);
                    this.p.setColor(872415231);
                    float f2 = height / 2.0f;
                    canvas.drawRoundRect(0.0f, 0.0f, width, height, f2, f2, this.p);
                    this.p.setShader(new LinearGradient(0.0f, 0.0f, width, 0.0f, -5214193, -17062, Shader.TileMode.CLAMP));
                    float f3 = f;
                    if (f3 > 0.0f) {
                        canvas.drawRoundRect(0.0f, 0.0f, Math.max(height, width * f3), height, f2, f2, this.p);
                    }
                }
            }, new LinearLayout.LayoutParams(0, px(6.0f), 1.0f));
            linearLayout2.addView(text(min + " / " + max, 11.0f, -1186094, true), lpLeft(8));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.topMargin = px(4.0f);
            linearLayout.addView(linearLayout2, layoutParams);
            int optInt = jSONObject2.optInt("xp");
            StringBuilder sb = z ? new StringBuilder("ГОТОВО — ЗАБЕРИТЕ  +") : new StringBuilder("НАГРАДА  +");
            sb.append(optInt);
            sb.append(" ОПЫТА");
            TextView text3 = text(sb.toString(), 10.0f, z ? -8397946 : -1006284, true);
            text3.setLetterSpacing(0.1f);
            text3.setPadding(0, px(4.0f), 0, 0);
            linearLayout.addView(text3);
        }
        frameLayout.addView(linearLayout);
        frameLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda494
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11016lambda$hubContract$85$rustalkertsSocialPage(view);
            }
        });
        pressable(frameLayout);
        return frameLayout;
    }

    /* renamed from: lambda$hubContract$85$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11016lambda$hubContract$85$rustalkertsSocialPage(View view) {
        m11078lambda$new$0$rustalkertsSocialPage(TAB_CONTRACTS);
    }

    /* JADX WARN: Removed duplicated region for block: B:108:0x0402  */
    /* JADX WARN: Removed duplicated region for block: B:111:0x0404  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void addClanBase(android.widget.LinearLayout r35, final org.json.JSONObject r36, final java.lang.String r37, boolean r38) {
        /*
            Method dump skipped, instructions count: 1068
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.ts.SocialPage.addClanBase(android.widget.LinearLayout, org.json.JSONObject, java.lang.String, boolean):void");
    }

    /* renamed from: lambda$addClanBase$88$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10806lambda$addClanBase$88$rustalkertsSocialPage(final String str, final int i, long j, final String str2, final String str3, View view) {
        confirm("Улучшить «" + str + "» до " + (i + 1) + " ур. за " + ShopPage.fmt(j) + " из казны клана?", "Улучшить", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10805lambda$addClanBase$87$rustalkertsSocialPage(str2, str3, str, i);
            }
        });
    }

    /* renamed from: lambda$addClanBase$87$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10805lambda$addClanBase$87$rustalkertsSocialPage(final String str, String str2, final String str3, final int i) {
        call(true, "clan", SocialApi.body("clan", str, "upgrade", str2), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda413
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10804lambda$addClanBase$86$rustalkertsSocialPage(str3, i, str, reply);
            }
        });
    }

    /* renamed from: lambda$addClanBase$86$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10804lambda$addClanBase$86$rustalkertsSocialPage(String str, int i, String str2, ShopApi.Reply reply) {
        if (reply == null) {
            toast("Нет связи с сервером", false);
            return;
        }
        if (!reply.ok()) {
            toast(SocialApi.error(reply), false);
            return;
        }
        toast("«" + str + "» — " + (i + 1) + " ур.", true);
        m11248lambda$warCard$420$rustalkertsSocialPage(str2);
    }

    /* renamed from: lambda$addClanBase$89$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10807lambda$addClanBase$89$rustalkertsSocialPage(String str, int i, JSONObject jSONObject, View view) {
        pickClanFrame(str, i, jSONObject.optJSONObject("clan") == null ? 0 : jSONObject.optJSONObject("clan").optInt("frame"));
    }

    /* renamed from: lambda$addClanBase$90$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10808lambda$addClanBase$90$rustalkertsSocialPage(String str, View view) {
        clanNews(str);
    }

    /* renamed from: lambda$addClanBase$92$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10810lambda$addClanBase$92$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda105
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10809lambda$addClanBase$91$rustalkertsSocialPage(str);
            }
        });
    }

    private void pickClanFrame(final String str, int i, int i2) {
        LinearLayout dialogBox = dialogBox("Рамка знамени", "Медпункт схрона открывает рамки знамени клана — их видят все");
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        final int i3 = 0;
        while (true) {
            if (i3 <= Math.min(i, SocialArt.CLAN_FRAMES.length - 1)) {
                TextView text = text(SocialArt.CLAN_FRAME_NAMES[i3], 11.0f, i3 == 0 ? -1186094 : SocialArt.CLAN_FRAMES[i3], true);
                text.setGravity(17);
                text.setPadding(px(8.0f), px(8.0f), px(8.0f), px(8.0f));
                text.setBackground(new HubViews.Panel(this.ctx, i3 == i2, -535094762, -401468912));
                text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda330
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        SocialPage.this.m11103lambda$pickClanFrame$94$rustalkertsSocialPage(str, i3, view);
                    }
                });
                pressable(text);
                linearLayout.addView(text, lpLeft(i3 == 0 ? 0 : 5));
                i3++;
            } else {
                HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.ctx);
                horizontalScrollView.addView(linearLayout);
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
                layoutParams.topMargin = px(10.0f);
                dialogBox.addView(horizontalScrollView, layoutParams);
                showLayer(dialogBox);
                return;
            }
        }
    }

    /* renamed from: lambda$pickClanFrame$94$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11103lambda$pickClanFrame$94$rustalkertsSocialPage(final String str, final int i, View view) {
        call(true, "clan", SocialApi.body("clan", str, "action", "frame", "frame", Integer.valueOf(i)), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda273
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m11102lambda$pickClanFrame$93$rustalkertsSocialPage(i, str, reply);
            }
        });
    }

    /* renamed from: lambda$pickClanFrame$93$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11102lambda$pickClanFrame$93$rustalkertsSocialPage(int i, String str, ShopApi.Reply reply) {
        closeLayer();
        if (reply == null) {
            toast("Нет связи с сервером", false);
            return;
        }
        if (!reply.ok()) {
            toast(SocialApi.error(reply), false);
            return;
        }
        toast("Рамка знамени: " + SocialArt.CLAN_FRAME_NAMES[i], true);
        m11248lambda$warCard$420$rustalkertsSocialPage(str);
    }

    private void clanNews(final String str) {
        LinearLayout dialogBox = dialogBox("Объявление в эфир", "Раз в сутки клан может сказать всей Зоне: набор бойцов, сбор на войну, итоги недели");
        final EditText field = field("Текст объявления", "", 140, false);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(42.0f));
        layoutParams.topMargin = px(10.0f);
        dialogBox.addView(field, layoutParams);
        SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "В эфир", true);
        plate.textDp = 13.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda426
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10958lambda$clanNews$96$rustalkertsSocialPage(field, str, view);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, px(42.0f));
        layoutParams2.topMargin = px(8.0f);
        dialogBox.addView(plate, layoutParams2);
        showLayer(dialogBox);
    }

    /* renamed from: lambda$clanNews$96$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10958lambda$clanNews$96$rustalkertsSocialPage(EditText editText, String str, View view) {
        String trim = editText.getText().toString().trim();
        if (trim.length() < 3) {
            toast("Слишком коротко", false);
        } else {
            hideKeyboard();
            call(true, "clan", SocialApi.body("clan", str, "action", "news", "text", trim), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda136
                @Override // ru.stalker.ts.SocialPage.Reply
                public final void done(ShopApi.Reply reply) {
                    SocialPage.this.m10957lambda$clanNews$95$rustalkertsSocialPage(reply);
                }
            });
        }
    }

    /* renamed from: lambda$clanNews$95$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10957lambda$clanNews$95$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null) {
            toast("Нет связи с сервером", false);
        } else if (!reply.ok()) {
            toast(SocialApi.error(reply), false);
        } else {
            closeLayer();
            toast("Объявление ушло в эфир", true);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v2 */
    /* JADX WARN: Type inference failed for: r7v3, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r7v9 */
    private void addClanLeague(LinearLayout linearLayout, JSONObject jSONObject, String str) {
        String str2;
        ?? r7;
        String str3;
        String str4;
        JSONObject optJSONObject = jSONObject.optJSONObject("league");
        if (optJSONObject == null) {
            return;
        }
        JSONArray optJSONArray = optJSONObject.optJSONArray("group");
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        float f = 10.0f;
        layoutParams.topMargin = px(10.0f);
        String str5 = "Лига кланов · " + optJSONObject.optString("tierName");
        if (optJSONObject.optInt("place") > 0) {
            str2 = optJSONObject.optInt("place") + " место";
        } else {
            str2 = null;
        }
        linearLayout.addView(header(str5, str2), layoutParams);
        int i = 0;
        int length = optJSONArray == null ? 0 : optJSONArray.length();
        int i2 = 0;
        while (i2 < length) {
            JSONObject optJSONObject2 = optJSONArray.optJSONObject(i2);
            boolean equals = str.equals(optJSONObject2.optString("id"));
            i2++;
            LinearLayout linearLayout2 = new LinearLayout(this.ctx);
            linearLayout2.setOrientation(i);
            linearLayout2.setGravity(16);
            linearLayout2.setPadding(px(8.0f), px(3.0f), px(f), px(3.0f));
            HubViews.Panel panel = new HubViews.Panel(this.ctx, equals, -535094762, -401468912);
            if (i2 <= 2) {
                panel.tint(710922344);
            } else if (i2 > length - 2 && length > 4) {
                panel.tint(719343676);
            }
            linearLayout2.setBackground(panel);
            linearLayout2.addView(text(String.valueOf(i2), 12.0f, i2 <= 2 ? -8397946 : -6515068, true), new LinearLayout.LayoutParams(px(22.0f), -2));
            linearLayout2.addView(new SocialViews.Hex(this.ctx, optJSONObject2.optInt("emblem"), optJSONObject2.optInt("color")), new LinearLayout.LayoutParams(px(24.0f), px(28.0f)));
            TextView text = text("[" + optJSONObject2.optString("tag") + "] " + optJSONObject2.optString("name"), 12.5f, SocialArt.clanColor(optJSONObject2.optInt("color")), true);
            text.setSingleLine(true);
            text.setEllipsize(TextUtils.TruncateAt.END);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams2.leftMargin = px(8.0f);
            linearLayout2.addView(text, layoutParams2);
            linearLayout2.addView(text(ShopPage.fmt(optJSONObject2.optLong("points")), 11.5f, -1186094, false));
            if (optJSONObject2.optLong("prize") > 0) {
                linearLayout2.addView(prizeTag(optJSONObject2.optLong("prize")), lpLeft(TAB_CONTRACTS));
            }
            final String optString = optJSONObject2.optString("id");
            if (!equals) {
                linearLayout2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda146
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        SocialPage.this.m10817lambda$addClanLeague$98$rustalkertsSocialPage(optString, view);
                    }
                });
                pressable(linearLayout2);
            }
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams3.topMargin = px(3.0f);
            linearLayout.addView(linearLayout2, layoutParams3);
            i = 0;
            f = 10.0f;
        }
        JSONObject optJSONObject3 = optJSONObject.optJSONObject("prizes");
        if (optJSONObject3 != null) {
            JSONArray optJSONArray2 = optJSONObject3.optJSONArray("list");
            boolean optBoolean = optJSONObject3.optBoolean("ok");
            String str6 = "";
            if (optJSONArray2 == null || optJSONArray2.length() == 0) {
                str3 = "";
            } else {
                str3 = "Призы недели в казну жетонов: " + prizeList(optJSONArray2) + ". ";
            }
            if (optBoolean) {
                str4 = "Клан проходит условия приза";
            } else {
                str4 = "Для приза: от " + optJSONObject3.optInt("minContrib", 3) + " бойцов, приносящих очки (сейчас " + optJSONObject3.optInt("contrib") + "), клану " + optJSONObject3.optInt("minDays", TAB_COOP) + " дней";
            }
            if (optJSONObject3.optInt("active") < optJSONObject3.optInt("minActive")) {
                str6 = "; в группе нужно " + optJSONObject3.optInt("minActive") + " кланов с очками";
            }
            TextView text2 = text(str3 + str4 + str6, 11.0f, optBoolean ? -13702 : -2304574, optBoolean);
            r7 = 0;
            text2.setPadding(0, px(5.0f), 0, 0);
            linearLayout.addView(text2);
        } else {
            r7 = 0;
        }
        TextView text3 = text("Очки — опыт бойцов за неделю. Двое первых поднимаются, двое последних опускаются; победителю группы +3 000 в казну", 10.5f, -6515068, r7);
        text3.setPadding(r7, px(4.0f), r7, r7);
        linearLayout.addView(text3);
    }

    /* renamed from: lambda$addClanLeague$98$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10817lambda$addClanLeague$98$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda368
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10816lambda$addClanLeague$97$rustalkertsSocialPage(str);
            }
        });
    }

    private void loadPhoto(final ImageView imageView, final long j, final boolean z) {
        final String str = j + (z ? "t" : "f");
        Bitmap bitmap = this.photoCache.get(str);
        if (bitmap != null) {
            imageView.setImageBitmap(bitmap);
        } else {
            imageView.setTag(str);
            this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda460
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11050lambda$loadPhoto$100$rustalkertsSocialPage(j, z, str, imageView);
                }
            });
        }
    }

    /* renamed from: lambda$loadPhoto$100$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11050lambda$loadPhoto$100$rustalkertsSocialPage(long j, boolean z, final String str, final ImageView imageView) {
        String str2;
        String str3 = z ? "thumb" : "full";
        JSONObject jSONObject = this.me;
        if (jSONObject != null) {
            str2 = "&me=" + jSONObject.optString("id");
        } else {
            str2 = "";
        }
        byte[] bytes = SocialApi.bytes("photos/file?id=" + j + "&size=" + str3 + str2);
        final Bitmap decodeByteArray = bytes == null ? null : BitmapFactory.decodeByteArray(bytes, 0, bytes.length);
        this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda399
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11051lambda$loadPhoto$99$rustalkertsSocialPage(decodeByteArray, str, imageView);
            }
        });
    }

    /* renamed from: lambda$loadPhoto$99$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11051lambda$loadPhoto$99$rustalkertsSocialPage(Bitmap bitmap, String str, ImageView imageView) {
        if (bitmap == null) {
            return;
        }
        this.photoCache.put(str, bitmap);
        if (str.equals(imageView.getTag())) {
            imageView.setImageBitmap(bitmap);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildPhotos() {
        String str;
        this.tab = 0;
        if (this.photoData == null) {
            setLoading("Проявляю снимки…");
        } else {
            renderPhotos();
        }
        JSONObject jSONObject = this.me;
        str = "";
        if (jSONObject != null) {
            str = "?id=" + jSONObject.optString("id") + (this.photoMine ? "&mine=1" : "");
        }
        call(false, "photos" + str, null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda344
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10913lambda$buildPhotos$101$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$buildPhotos$101$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10913lambda$buildPhotos$101$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            if (this.photoData == null) {
                setError(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), new SocialPage$$ExternalSyntheticLambda108(this));
            }
        } else {
            JSONArray optJSONArray = reply.body.optJSONArray("list");
            this.photoData = optJSONArray;
            if (optJSONArray == null) {
                this.photoData = new JSONArray();
            }
            renderPhotos();
        }
    }

    private void renderPhotos() {
        FrameLayout panel = panel();
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        TextView text = text("ФОТО ЗОНЫ", 15.0f, -1006284, true);
        text.setLetterSpacing(0.2f);
        linearLayout2.addView(text);
        linearLayout2.addView(new View(this.ctx), new LinearLayout.LayoutParams(0, 1, 1.0f));
        linearLayout2.addView(chip("Лучшие", !this.photoMine, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda301
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11192lambda$renderPhotos$102$rustalkertsSocialPage();
            }
        }));
        if (this.me != null) {
            linearLayout2.addView(chip("Мои", this.photoMine, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda302
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11193lambda$renderPhotos$103$rustalkertsSocialPage();
                }
            }));
            SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Выложить снимок", true);
            plate.textDp = 12.0f;
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda303
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11194lambda$renderPhotos$104$rustalkertsSocialPage(view);
                }
            });
            linearLayout2.addView(plate, lpLeftSized(8, 170, 36));
        }
        linearLayout.addView(linearLayout2);
        if (this.photoData.length() == 0) {
            FrameLayout frameLayout = new FrameLayout(this.ctx);
            ImageView imageView = new ImageView(this.ctx);
            imageView.setImageBitmap(SocialArt.res(this.ctx, "sc_photo_empty"));
            imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
            imageView.setAlpha(0.55f);
            frameLayout.addView(imageView, new FrameLayout.LayoutParams(-1, -1));
            TextView text2 = text(this.photoMine ? "Вы ещё ничего не выкладывали. Снимите красивый вид в игре и поделитесь — после проверки его увидит вся Зона" : "Пока пусто. Станьте первым — выложите свой лучший кадр из Зоны", 13.0f, -1186094, true);
            text2.setGravity(17);
            text2.setPadding(px(30.0f), 0, px(30.0f), 0);
            text2.setShadowLayer(px(6.0f), 0.0f, 0.0f, -16777216);
            frameLayout.addView(text2, new FrameLayout.LayoutParams(-1, -1, 17));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
            layoutParams.topMargin = px(8.0f);
            linearLayout.addView(frameLayout, layoutParams);
        } else {
            SocialViews.Grid grid = new SocialViews.Grid(this.ctx, 190, px(150.0f));
            grid.gap = px(6.0f);
            for (int i = 0; i < this.photoData.length(); i++) {
                grid.addView(photoCard(this.photoData.optJSONObject(i)));
            }
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
            layoutParams2.topMargin = px(8.0f);
            linearLayout.addView(scroll(grid), layoutParams2);
        }
        panel.addView(linearLayout);
        setScreen(panel);
    }

    /* renamed from: lambda$renderPhotos$102$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11192lambda$renderPhotos$102$rustalkertsSocialPage() {
        this.photoMine = false;
        this.photoData = null;
        buildPhotos();
    }

    /* renamed from: lambda$renderPhotos$103$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11193lambda$renderPhotos$103$rustalkertsSocialPage() {
        this.photoMine = true;
        this.photoData = null;
        buildPhotos();
    }

    /* renamed from: lambda$renderPhotos$104$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11194lambda$renderPhotos$104$rustalkertsSocialPage(View view) {
        photoUpload();
    }

    private View photoCard(final JSONObject jSONObject) {
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setBackground(new HubViews.Panel(this.ctx, false));
        ImageView imageView = new ImageView(this.ctx);
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        imageView.setBackgroundColor(-15592944);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        layoutParams.setMargins(px(1.0f), px(1.0f), px(1.0f), px(1.0f));
        frameLayout.addView(imageView, layoutParams);
        loadPhoto(imageView, jSONObject.optLong("id"), true);
        View view = new View(this.ctx);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{0, 0, -536344569}));
        frameLayout.addView(view, layoutParams);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(80);
        linearLayout.setPadding(px(8.0f), 0, px(8.0f), px(6.0f));
        if (!jSONObject.optString("caption").isEmpty()) {
            TextView text = text(jSONObject.optString("caption"), 11.5f, -1186094, true);
            text.setSingleLine(true);
            text.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout.addView(text);
        }
        String optString = jSONObject.optString("status", "approved");
        linearLayout.addView(text(jSONObject.optString("nick") + "  ·  ♥ " + jSONObject.optInt("likes") + ("pending".equals(optString) ? "  ·  на проверке" : "rejected".equals(optString) ? "  ·  отклонено" : ""), 9.5f, "pending".equals(optString) ? -1006284 : "rejected".equals(optString) ? -30096 : -4870502, false));
        frameLayout.addView(linearLayout, layoutParams);
        frameLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda206
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                SocialPage.this.m11089lambda$photoCard$105$rustalkertsSocialPage(jSONObject, view2);
            }
        });
        pressable(frameLayout);
        return frameLayout;
    }

    /* renamed from: lambda$photoCard$105$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11089lambda$photoCard$105$rustalkertsSocialPage(JSONObject jSONObject, View view) {
        photoView(jSONObject);
    }

    private void photoView(final JSONObject jSONObject) {
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setBackground(new HubViews.Panel(this.ctx, false));
        ImageView imageView = new ImageView(this.ctx);
        imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
        loadPhoto(imageView, jSONObject.optLong("id"), true);
        loadPhoto(imageView, jSONObject.optLong("id"), false);
        float f = this.ctx.getResources().getDisplayMetrics().heightPixels;
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, (int) (0.62f * f));
        layoutParams.setMargins(px(6.0f), px(6.0f), px(6.0f), 0);
        frameLayout.addView(imageView, layoutParams);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(px(12.0f), 0, px(12.0f), px(8.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        if (!jSONObject.optString("caption").isEmpty()) {
            linearLayout2.addView(text(jSONObject.optString("caption"), 13.0f, -1186094, true));
        }
        String str = "";
        if (!jSONObject.optString("game").isEmpty()) {
            String gameName = gameName(jSONObject.optString("game"));
            if (!jSONObject.optString("level").isEmpty()) {
                str = " · " + SocialViews.SectionMap.nameOf(SocialViews.SectionMap.sectionOf(jSONObject.optString("game"), jSONObject.optString("level")));
            }
            str = gameName + str + " · ";
        }
        linearLayout2.addView(text(jSONObject.optString("nick") + " · " + str + feedAgo(jSONObject.optLong("at")), 10.5f, -6515068, false));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        if (this.me != null && "approved".equals(jSONObject.optString("status", "approved"))) {
            boolean optBoolean = jSONObject.optBoolean("liked");
            final TextView text = text((optBoolean ? "♥ " : "♡ ") + jSONObject.optInt("likes"), 15.0f, optBoolean ? -38304 : -1186094, true);
            text.setPadding(px(10.0f), px(6.0f), px(10.0f), px(6.0f));
            text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda255
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11099lambda$photoView$107$rustalkertsSocialPage(jSONObject, text, view);
                }
            });
            linearLayout.addView(text);
            if (!jSONObject.optBoolean("mine")) {
                TextView text2 = text("Пожаловаться", 11.0f, -7567756, false);
                text2.setPadding(px(10.0f), px(6.0f), 0, px(6.0f));
                text2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda256
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        SocialPage.this.m11101lambda$photoView$109$rustalkertsSocialPage(jSONObject, view);
                    }
                });
                linearLayout.addView(text2);
            }
        }
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-1, -2, 80));
        int i = this.ctx.getResources().getDisplayMetrics().widthPixels;
        showLayer(frameLayout);
        frameLayout.getLayoutParams().width = (int) (i * 0.7f);
        frameLayout.getLayoutParams().height = (int) (f * 0.85f);
    }

    /* renamed from: lambda$photoView$107$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11099lambda$photoView$107$rustalkertsSocialPage(final JSONObject jSONObject, final TextView textView, View view) {
        call(true, "photos", SocialApi.body("like", Long.valueOf(jSONObject.optLong("id"))), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda129
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m11098lambda$photoView$106$rustalkertsSocialPage(jSONObject, textView, reply);
            }
        });
    }

    /* renamed from: lambda$photoView$106$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11098lambda$photoView$106$rustalkertsSocialPage(JSONObject jSONObject, TextView textView, ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            toast(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), false);
            return;
        }
        try {
            boolean optBoolean = jSONObject.optBoolean("liked");
            int i = 1;
            jSONObject.put("liked", !optBoolean);
            int optInt = jSONObject.optInt("likes");
            if (optBoolean) {
                i = -1;
            }
            jSONObject.put("likes", Math.max(0, optInt + i));
        } catch (Exception unused) {
        }
        String str = jSONObject.optBoolean("liked") ? "♥ " : "♡ ";
        textView.setText(str + jSONObject.optInt("likes"));
        textView.setTextColor(jSONObject.optBoolean("liked") ? -38304 : -1186094);
    }

    /* renamed from: lambda$photoView$109$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11101lambda$photoView$109$rustalkertsSocialPage(JSONObject jSONObject, View view) {
        call(true, "photos", SocialApi.body("report", Long.valueOf(jSONObject.optLong("id"))), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda231
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m11100lambda$photoView$108$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$photoView$108$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11100lambda$photoView$108$rustalkertsSocialPage(ShopApi.Reply reply) {
        toast((reply == null || !reply.ok()) ? reply == null ? "Нет связи с сервером" : SocialApi.error(reply) : "Жалоба отправлена — проверим", reply != null && reply.ok());
        closeLayer();
    }

    private void photoUpload() {
        File[] listFiles;
        if (this.me == null) {
            return;
        }
        File shopDir = this.host.shopDir();
        ArrayList arrayList = new ArrayList();
        if (shopDir != null && (listFiles = new File(shopDir.getParentFile(), "screenshots").listFiles(new FilenameFilter() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda93
            @Override // java.io.FilenameFilter
            public final boolean accept(File file, String str) {
                boolean matches;
                matches = str.toLowerCase(Locale.ROOT).matches(".*\\.(jpg|jpeg|png)$");
                return matches;
            }
        })) != null) {
            Arrays.sort(listFiles, new Comparator() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda94
                @Override // java.util.Comparator
                public final int compare(Object obj, Object obj2) {
                    int compare;
                    compare = Long.compare(((File) obj2).lastModified(), ((File) obj).lastModified());
                    return compare;
                }
            });
            for (int i = 0; i < Math.min(18, listFiles.length); i++) {
                arrayList.add(listFiles[i]);
            }
        }
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(new HubViews.Panel(this.ctx, false));
        linearLayout.setPadding(px(14.0f), px(12.0f), px(14.0f), px(12.0f));
        TextView text = text("ВЫЛОЖИТЬ СНИМОК", 14.0f, -13702, true);
        text.setLetterSpacing(0.12f);
        linearLayout.addView(text);
        linearLayout.addView(text(arrayList.isEmpty() ? "Снимков из игры не нашлось — выберите картинку в галерее телефона" : "Выберите кадр из игры или из галереи. Перед показом снимок проверят админы", 10.5f, -6515068, false));
        final byte[][] bArr = {null};
        final ImageView imageView = new ImageView(this.ctx);
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        imageView.setBackgroundColor(-15592944);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        Iterator it = arrayList.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            final File file = (File) it.next();
            ImageView imageView2 = new ImageView(this.ctx);
            imageView2.setScaleType(ImageView.ScaleType.CENTER_CROP);
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inSampleSize = 8;
            imageView2.setImageBitmap(BitmapFactory.decodeFile(file.getAbsolutePath(), options));
            imageView2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda95
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11090lambda$photoUpload$112$rustalkertsSocialPage(bArr, file, imageView, view);
                }
            });
            linearLayout2.addView(imageView2, lpLeftSized(linearLayout2.getChildCount() == 0 ? 0 : 5, 84, 50));
        }
        SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Из галереи", false);
        plate.textDp = 11.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda96
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11094lambda$photoUpload$116$rustalkertsSocialPage(bArr, imageView, view);
            }
        });
        linearLayout2.addView(plate, lpLeftSized(linearLayout2.getChildCount() == 0 ? 0 : 8, 120, 50));
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.ctx);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        horizontalScrollView.addView(linearLayout2);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(8.0f);
        linearLayout.addView(horizontalScrollView, layoutParams);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, px(110.0f));
        layoutParams2.topMargin = px(8.0f);
        linearLayout.addView(imageView, layoutParams2);
        final EditText field = field("Подпись (необязательно)", "", 100, false);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, px(40.0f));
        layoutParams3.topMargin = px(8.0f);
        linearLayout.addView(field, layoutParams3);
        final SocialViews.Plate plate2 = new SocialViews.Plate(this.ctx, "Отправить на проверку", true);
        plate2.textDp = 13.0f;
        plate2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda97
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11097lambda$photoUpload$119$rustalkertsSocialPage(bArr, plate2, field, view);
            }
        });
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, px(42.0f));
        layoutParams4.topMargin = px(8.0f);
        linearLayout.addView(plate2, layoutParams4);
        showLayer(linearLayout);
        linearLayout.getLayoutParams().width = Math.min(px(560.0f), (int) (this.ctx.getResources().getDisplayMetrics().widthPixels * 0.75f));
    }

    /* renamed from: lambda$photoUpload$112$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11090lambda$photoUpload$112$rustalkertsSocialPage(byte[][] bArr, File file, ImageView imageView, View view) {
        try {
            bArr[0] = ShopPage.readAll(file);
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inSampleSize = 4;
            byte[] bArr2 = bArr[0];
            imageView.setImageBitmap(BitmapFactory.decodeByteArray(bArr2, 0, bArr2.length, options));
        } catch (Exception unused) {
            toast("Не удалось прочитать снимок", false);
        }
    }

    /* renamed from: lambda$photoUpload$116$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11094lambda$photoUpload$116$rustalkertsSocialPage(final byte[][] bArr, final ImageView imageView, View view) {
        this.host.pickImage(new Consumer() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda135
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                SocialPage.this.m11093lambda$photoUpload$115$rustalkertsSocialPage(bArr, imageView, (Uri) obj);
            }
        });
    }

    /* renamed from: lambda$photoUpload$115$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11093lambda$photoUpload$115$rustalkertsSocialPage(final byte[][] bArr, final ImageView imageView, final Uri uri) {
        if (uri == null) {
            return;
        }
        this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda397
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11092lambda$photoUpload$114$rustalkertsSocialPage(uri, bArr, imageView);
            }
        });
    }

    /* renamed from: lambda$photoUpload$114$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11092lambda$photoUpload$114$rustalkertsSocialPage(Uri uri, final byte[][] bArr, final ImageView imageView) {
        final byte[] bArr2 = null;
        try {
            InputStream openInputStream = this.ctx.getContentResolver().openInputStream(uri);
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                byte[] bArr3 = new byte[65536];
                do {
                    int read = openInputStream.read(bArr3);
                    if (read <= 0) {
                        break;
                    } else {
                        byteArrayOutputStream.write(bArr3, 0, read);
                    }
                } while (byteArrayOutputStream.size() <= 8388608);
                bArr2 = byteArrayOutputStream.toByteArray();
                if (openInputStream != null) {
                    openInputStream.close();
                }
            } finally {
            }
        } catch (Exception unused) {
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda408
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11091lambda$photoUpload$113$rustalkertsSocialPage(bArr2, bArr, imageView);
            }
        });
    }

    /* renamed from: lambda$photoUpload$113$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11091lambda$photoUpload$113$rustalkertsSocialPage(byte[] bArr, byte[][] bArr2, ImageView imageView) {
        if (bArr == null || bArr.length > 8388608) {
            toast("Картинка не читается или больше 8 МБ", false);
            return;
        }
        bArr2[0] = bArr;
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inSampleSize = 4;
        imageView.setImageBitmap(BitmapFactory.decodeByteArray(bArr, 0, bArr.length, options));
    }

    /* renamed from: lambda$photoUpload$119$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11097lambda$photoUpload$119$rustalkertsSocialPage(byte[][] bArr, final SocialViews.Plate plate, EditText editText, View view) {
        if (bArr[0] == null) {
            toast("Сначала выберите снимок", false);
            return;
        }
        if (plate.busy) {
            return;
        }
        plate.busy = true;
        plate.invalidate();
        final String trim = editText.getText().toString().trim();
        final byte[] bArr2 = bArr[0];
        final String optString = this.me.optString("id");
        this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda295
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11096lambda$photoUpload$118$rustalkertsSocialPage(optString, trim, bArr2, plate);
            }
        });
    }

    /* renamed from: lambda$photoUpload$118$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11096lambda$photoUpload$118$rustalkertsSocialPage(String str, String str2, byte[] bArr, final SocialViews.Plate plate) {
        final ShopApi.Reply reply;
        try {
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            linkedHashMap.put("id", str);
            linkedHashMap.put("caption", str2);
            linkedHashMap.put("game", "ts");
            reply = SocialApi.upload("photos", linkedHashMap, bArr, "shot.jpg");
        } catch (Exception unused) {
            reply = null;
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda19
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11095lambda$photoUpload$117$rustalkertsSocialPage(plate, reply);
            }
        });
    }

    /* renamed from: lambda$photoUpload$117$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11095lambda$photoUpload$117$rustalkertsSocialPage(SocialViews.Plate plate, ShopApi.Reply reply) {
        plate.busy = false;
        plate.invalidate();
        if (reply == null) {
            toast("Нет связи с сервером", false);
            return;
        }
        if (!reply.ok()) {
            toast(SocialApi.error(reply), false);
            return;
        }
        closeLayer();
        toast("Снимок отправлен — после проверки его увидит вся Зона", true);
        this.photoMine = true;
        this.photoData = null;
        if (this.current == this.photoScreen) {
            buildPhotos();
        }
    }

    private void loadMpHq() {
        String str;
        if (System.currentTimeMillis() - this.mpAt < 30000) {
            return;
        }
        this.mpAt = System.currentTimeMillis();
        JSONObject jSONObject = this.me;
        if (jSONObject != null) {
            str = "&me=" + jSONObject.optString("id");
        } else {
            str = "";
        }
        final String str2 = "mp?v=hq&g=ts" + str;
        this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda34
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11049lambda$loadMpHq$121$rustalkertsSocialPage(str2);
            }
        });
    }

    /* renamed from: lambda$loadMpHq$121$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11049lambda$loadMpHq$121$rustalkertsSocialPage(String str) {
        final ShopApi.Reply reply;
        try {
            reply = SocialApi.get(str);
        } catch (Exception unused) {
            reply = null;
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda84
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11048lambda$loadMpHq$120$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$loadMpHq$120$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11048lambda$loadMpHq$120$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            return;
        }
        this.mpHq = reply.body;
        if (this.current != this.hubScreen || this.zone == null) {
            return;
        }
        renderHub();
    }

    private void loadSeasonLeague() {
        if (this.me == null || System.currentTimeMillis() - this.slAt < 60000) {
            return;
        }
        this.slAt = System.currentTimeMillis();
        final String optString = this.me.optString("id");
        this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda100
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11053lambda$loadSeasonLeague$123$rustalkertsSocialPage(optString);
            }
        });
    }

    /* renamed from: lambda$loadSeasonLeague$123$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11053lambda$loadSeasonLeague$123$rustalkertsSocialPage(String str) {
        final ShopApi.Reply reply;
        final ShopApi.Reply reply2;
        final ShopApi.Reply reply3 = null;
        try {
            reply = SocialApi.get("season?id=" + str);
        } catch (Exception unused) {
            reply = null;
        }
        try {
            reply2 = SocialApi.get("league?id=" + str);
        } catch (Exception unused2) {
            reply2 = null;
        }
        try {
            reply3 = SocialApi.get("prizes?id=" + str);
        } catch (Exception unused3) {
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda142
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11052lambda$loadSeasonLeague$122$rustalkertsSocialPage(reply, reply2, reply3);
            }
        });
    }

    /* renamed from: lambda$loadSeasonLeague$122$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11052lambda$loadSeasonLeague$122$rustalkertsSocialPage(ShopApi.Reply reply, ShopApi.Reply reply2, ShopApi.Reply reply3) {
        if (reply != null && reply.ok()) {
            this.seasonData = reply.body;
        }
        if (reply2 != null && reply2.ok()) {
            this.leagueData = reply2.body;
        }
        if (reply3 != null && reply3.ok()) {
            this.prizeData = reply3.body;
        }
        if (this.current != this.hubScreen || this.zone == null) {
            return;
        }
        renderHub();
        maybePrizePopup();
    }

    private int leaguePlace() {
        JSONObject jSONObject = this.leagueData;
        JSONArray optJSONArray = jSONObject == null ? null : jSONObject.optJSONArray("group");
        if (optJSONArray != null) {
            int i = 0;
            while (i < optJSONArray.length()) {
                boolean optBoolean = optJSONArray.optJSONObject(i).optBoolean("me");
                i++;
                if (optBoolean) {
                    return i;
                }
            }
        }
        return 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildSeason() {
        String str;
        this.tab = TAB_CONTRACTS;
        if (this.seasonData == null) {
            setLoading("Сверяю путь…");
        } else {
            renderSeason();
        }
        JSONObject jSONObject = this.me;
        if (jSONObject != null) {
            str = "?id=" + jSONObject.optString("id");
        } else {
            str = "";
        }
        call(false, "season" + str, null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda429
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10916lambda$buildSeason$124$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$buildSeason$124$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10916lambda$buildSeason$124$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply != null && reply.ok()) {
            this.seasonData = reply.body;
            renderSeason();
        } else if (this.seasonData == null) {
            setError(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), new SocialPage$$ExternalSyntheticLambda99(this));
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:16:0x005e  */
    /* JADX WARN: Removed duplicated region for block: B:19:0x007a  */
    /* JADX WARN: Removed duplicated region for block: B:23:0x007d  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private android.view.View rewardView(org.json.JSONObject r11, final boolean r12, final boolean r13, final boolean r14) {
        /*
            r10 = this;
            java.lang.String r2 = "kind"
            java.lang.String r2 = r11.optString(r2)
            java.lang.String r3 = "art"
            boolean r4 = r11.isNull(r3)
            r5 = 0
            if (r4 == 0) goto L11
            r3 = r5
            goto L15
        L11:
            java.lang.String r3 = r11.optString(r3, r5)
        L15:
            java.lang.String r4 = "frame"
            boolean r4 = r4.equals(r2)
            if (r4 == 0) goto L34
            if (r3 == 0) goto L34
            android.content.Context r4 = r10.ctx
            java.lang.StringBuilder r6 = new java.lang.StringBuilder
            java.lang.String r7 = "sc_"
            r6.<init>(r7)
            r6.append(r3)
            java.lang.String r6 = r6.toString()
            android.graphics.Bitmap r4 = ru.stalker.ts.SocialArt.res(r4, r6)
            goto L35
        L34:
            r4 = r5
        L35:
            java.lang.String r6 = "color"
            boolean r2 = r6.equals(r2)
            if (r2 == 0) goto L51
            if (r3 == 0) goto L51
            java.lang.String r2 = "#"
            java.lang.String r6 = ""
            java.lang.String r2 = r3.replace(r2, r6)     // Catch: java.lang.NumberFormatException -> L51
            r3 = 16
            int r2 = java.lang.Integer.parseInt(r2, r3)     // Catch: java.lang.NumberFormatException -> L51
            r3 = -16777216(0xffffffffff000000, float:-1.7014118E38)
            r2 = r2 | r3
            goto L52
        L51:
            r2 = 0
        L52:
            r7 = r2
            java.lang.String r2 = "name"
            java.lang.String r8 = r11.optString(r2)
            org.json.JSONObject r0 = r10.me
            if (r0 != 0) goto L5e
            goto L6b
        L5e:
            android.content.Context r2 = r10.ctx
            java.lang.String r3 = "portrait"
            r5 = 1
            int r0 = r0.optInt(r3, r5)
            android.graphics.Bitmap r5 = ru.stalker.ts.SocialArt.avatar(r2, r0)
        L6b:
            r6 = r5
            ru.stalker.ts.SocialPage$12 r0 = new ru.stalker.ts.SocialPage$12
            android.content.Context r2 = r10.ctx
            r1 = r10
            r9 = r13
            r3 = r14
            r5 = r4
            r4 = r12
            r0.<init>(r2)
            if (r12 == 0) goto L7d
            r1 = 1065353216(0x3f800000, float:1.0)
            goto L80
        L7d:
            r1 = 1058977874(0x3f1eb852, float:0.62)
        L80:
            r0.setAlpha(r1)
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.ts.SocialPage.rewardView(org.json.JSONObject, boolean, boolean, boolean):android.view.View");
    }

    private void renderSeason() {
        boolean z;
        String str;
        boolean z2;
        int i;
        JSONArray jSONArray;
        int i2;
        int i3;
        boolean z3;
        char c;
        JSONArray jSONArray2;
        final JSONObject jSONObject = this.seasonData;
        String str2 = "level";
        int optInt = jSONObject.optInt("level");
        int max = Math.max(1, jSONObject.optInt("perLevel", 300));
        boolean optBoolean = jSONObject.optBoolean("premium");
        final HashSet hashSet = new HashSet();
        JSONArray optJSONArray = jSONObject.optJSONArray("owned");
        if (optJSONArray != null) {
            for (int i4 = 0; i4 < optJSONArray.length(); i4++) {
                hashSet.add(optJSONArray.optString(i4));
            }
        }
        JSONObject optJSONObject = jSONObject.optJSONObject("equip");
        final HashSet hashSet2 = new HashSet();
        if (optJSONObject != null) {
            String[] strArr = {"frame", "title", "color"};
            for (int i5 = 0; i5 < 3; i5++) {
                String str3 = strArr[i5];
                if (!optJSONObject.isNull(str3)) {
                    hashSet2.add(optJSONObject.optString(str3));
                }
            }
        }
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setBackground(new HubViews.Panel(this.ctx, false));
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_season_bg));
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        imageView.setAlpha(0.75f);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        layoutParams.setMargins(px(1.0f), px(1.0f), px(1.0f), px(1.0f));
        frameLayout.addView(imageView, layoutParams);
        View view = new View(this.ctx);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-536344569, 1074268167, -804780025}));
        frameLayout.addView(view, layoutParams);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(px(14.0f), px(10.0f), px(14.0f), px(8.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        TextView text = text(("Путь сталкера · " + jSONObject.optString("name")).toUpperCase(SocialViews.RU), 10.0f, -1006284, true);
        text.setLetterSpacing(0.18f);
        linearLayout3.addView(text);
        TextView text2 = text("УРОВЕНЬ " + optInt + " ИЗ 50", 22.0f, -1186094, true);
        text2.setLetterSpacing(0.06f);
        linearLayout3.addView(text2);
        long optLong = jSONObject.optLong("xp");
        if (optInt >= 50) {
            str = "Путь пройден";
            z = optBoolean;
        } else {
            z = optBoolean;
            str = "До следующего: " + ShopPage.fmt((max * (optInt + 1)) - optLong) + " опыта";
        }
        boolean z4 = z;
        linearLayout3.addView(text(str + "  ·  до конца сезона " + jSONObject.optInt("daysLeft") + " " + SocialViews.plural(jSONObject.optInt("daysLeft"), "день", "дня", "дней"), 10.5f, -2304574, false));
        linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(0, -2, 1.0f));
        if (this.me != null && !z4) {
            LinearLayout linearLayout4 = new LinearLayout(this.ctx);
            linearLayout4.setOrientation(0);
            linearLayout4.setGravity(16);
            linearLayout4.setBackground(new HubViews.Panel(this.ctx, true, -266069493, -183366394));
            linearLayout4.setPadding(px(8.0f), px(4.0f), px(12.0f), px(4.0f));
            ImageView imageView2 = new ImageView(this.ctx);
            imageView2.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_pass_badge));
            linearLayout4.addView(imageView2, new LinearLayout.LayoutParams(px(34.0f), px(34.0f)));
            LinearLayout linearLayout5 = new LinearLayout(this.ctx);
            linearLayout5.setOrientation(1);
            TextView text3 = text("ПРОПУСК СТАЛКЕРА", 11.5f, -13702, true);
            text3.setLetterSpacing(0.1f);
            linearLayout5.addView(text3);
            linearLayout5.addView(text(ShopPage.fmt(jSONObject.optInt("price", 299)) + " жетонов · только облик", 10.0f, -2304574, false));
            linearLayout4.addView(linearLayout5, lpLeft(8));
            linearLayout4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda9
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    SocialPage.this.m11199lambda$renderSeason$127$rustalkertsSocialPage(jSONObject, view2);
                }
            });
            pressable(linearLayout4);
            linearLayout2.addView(linearLayout4);
        } else if (z4) {
            TextView text4 = text("★ ПРОПУСК СТАЛКЕРА", 11.0f, -13702, true);
            text4.setLetterSpacing(0.1f);
            linearLayout2.addView(text4);
        }
        linearLayout.addView(linearLayout2);
        LinearLayout linearLayout6 = new LinearLayout(this.ctx);
        linearLayout6.setOrientation(0);
        linearLayout6.setPadding(px(4.0f), 0, px(40.0f), 0);
        JSONArray optJSONArray2 = jSONObject.optJSONArray("track");
        int px = px(80.0f);
        JSONArray optJSONArray3 = jSONObject.optJSONArray("special");
        int length = optJSONArray3 == null ? 0 : optJSONArray3.length();
        int i6 = 0;
        while (i6 < length) {
            final JSONObject optJSONObject2 = optJSONArray3.optJSONObject(i6);
            if (optJSONObject2 == null) {
                jSONArray2 = optJSONArray3;
            } else {
                final String optString = optJSONObject2.optString("id");
                LinearLayout linearLayout7 = new LinearLayout(this.ctx);
                linearLayout7.setOrientation(1);
                linearLayout7.setGravity(1);
                jSONArray2 = optJSONArray3;
                View rewardView = rewardView(optJSONObject2, true, true, hashSet2.contains(optString));
                rewardView.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda10
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view2) {
                        SocialPage.this.m11200lambda$renderSeason$128$rustalkertsSocialPage(optJSONObject2, hashSet2, optString, view2);
                    }
                });
                linearLayout7.addView(rewardView, new LinearLayout.LayoutParams(px(72.0f), px(82.0f)));
                TextView text5 = text("★ ОСОБАЯ", 9.5f, -12590129, true);
                text5.setGravity(17);
                linearLayout7.addView(text5, new LinearLayout.LayoutParams(px, px(34.0f)));
                linearLayout6.addView(linearLayout7, new LinearLayout.LayoutParams(px, -2));
            }
            i6++;
            optJSONArray3 = jSONArray2;
        }
        if (optJSONArray2 != null) {
            int i7 = 0;
            while (i7 < optJSONArray2.length()) {
                JSONObject optJSONObject3 = optJSONArray2.optJSONObject(i7);
                int optInt2 = optJSONObject3.optInt(str2);
                final boolean z5 = optInt >= optInt2;
                LinearLayout linearLayout8 = new LinearLayout(this.ctx);
                linearLayout8.setOrientation(1);
                linearLayout8.setGravity(1);
                final JSONObject optJSONObject4 = optJSONObject3.optJSONObject("free");
                String str4 = str2;
                final JSONObject optJSONObject5 = optJSONObject3.optJSONObject("paid");
                if (optJSONObject4 != null) {
                    View rewardView2 = rewardView(optJSONObject4, z5, hashSet.contains(optJSONObject4.optString("id")), hashSet2.contains(optJSONObject4.optString("id")));
                    i = optInt;
                    jSONArray = optJSONArray2;
                    i2 = length;
                    i3 = optInt2;
                    z3 = true;
                    hashSet = hashSet;
                    rewardView2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda11
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view2) {
                            SocialPage.this.m11201lambda$renderSeason$129$rustalkertsSocialPage(optJSONObject4, z5, hashSet, hashSet2, view2);
                        }
                    });
                    z2 = z5;
                    linearLayout8.addView(rewardView2, new LinearLayout.LayoutParams(px(72.0f), px(82.0f)));
                } else {
                    z2 = z5;
                    i = optInt;
                    jSONArray = optJSONArray2;
                    i2 = length;
                    i3 = optInt2;
                    z3 = true;
                    linearLayout8.addView(new View(this.ctx), new LinearLayout.LayoutParams(px(72.0f), px(82.0f)));
                }
                boolean z6 = i3 == i + 1 ? z3 : false;
                HashSet hashSet3 = hashSet2;
                final int i8 = i3;
                HashSet hashSet4 = hashSet;
                final boolean z7 = z6;
                final boolean z8 = z2;
                linearLayout8.addView(new View(this.ctx) { // from class: ru.stalker.ts.SocialPage.13
                    final Paint p = new Paint(1);
                    final TextPaint tp = new TextPaint(1);

                    @Override // android.view.View
                    protected void onDraw(Canvas canvas) {
                        float f;
                        float width = getWidth();
                        float height = getHeight() / 2.0f;
                        this.p.setColor(z8 ? -1006284 : 1441324224);
                        canvas.drawRect(0.0f, height - SocialPage.this.px(1.5f), width, height + SocialPage.this.px(1.5f), this.p);
                        float px2 = SocialPage.this.px(z7 ? 13.0f : 11.0f);
                        if (z7) {
                            f = 1.5f;
                            float f2 = width / 2.0f;
                            float f3 = px2 * 2.0f;
                            this.p.setShader(new RadialGradient(f2, height, f3, -1997494988, 15770932, Shader.TileMode.CLAMP));
                            canvas.drawCircle(f2, height, f3, this.p);
                            this.p.setShader(null);
                        } else {
                            f = 1.5f;
                        }
                        this.p.setColor(z8 ? -1006284 : -15001066);
                        float f4 = width / 2.0f;
                        canvas.drawCircle(f4, height, px2, this.p);
                        this.p.setStyle(Paint.Style.STROKE);
                        this.p.setStrokeWidth(SocialPage.this.px(f));
                        this.p.setColor((z8 || z7) ? -13702 : 1726536896);
                        canvas.drawCircle(f4, height, px2, this.p);
                        this.p.setStyle(Paint.Style.FILL);
                        this.tp.setTypeface(SocialArt.COND);
                        this.tp.setTextAlign(Paint.Align.CENTER);
                        this.tp.setTextSize(SocialPage.this.px(10.5f));
                        this.tp.setColor(z8 ? -15068666 : -1186094);
                        canvas.drawText(String.valueOf(i8), f4, height + SocialPage.this.px(4.0f), this.tp);
                    }
                }, new LinearLayout.LayoutParams(px, px(34.0f)));
                if (optJSONObject5 != null) {
                    final boolean z9 = (z8 && z4) ? z3 : false;
                    View rewardView3 = rewardView(optJSONObject5, z9, hashSet4.contains(optJSONObject5.optString("id")), hashSet3.contains(optJSONObject5.optString("id")));
                    hashSet = hashSet4;
                    hashSet2 = hashSet3;
                    rewardView3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda12
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view2) {
                            SocialPage.this.m11202lambda$renderSeason$130$rustalkertsSocialPage(optJSONObject5, z9, hashSet, hashSet2, view2);
                        }
                    });
                    c = 0;
                    linearLayout8.addView(rewardView3, new LinearLayout.LayoutParams(px(72.0f), px(82.0f)));
                } else {
                    hashSet = hashSet4;
                    hashSet2 = hashSet3;
                    c = 0;
                }
                linearLayout6.addView(linearLayout8, new LinearLayout.LayoutParams(px, -2));
                i7++;
                optJSONArray2 = jSONArray;
                length = i2;
                str2 = str4;
                optInt = i;
            }
        }
        int i9 = optInt;
        int i10 = length;
        final HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.ctx);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        horizontalScrollView.addView(linearLayout6);
        final int max2 = i10 > 0 ? 0 : Math.max(0, (i9 - 2) * px);
        horizontalScrollView.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                horizontalScrollView.scrollTo(max2, 0);
            }
        });
        LinearLayout linearLayout9 = new LinearLayout(this.ctx);
        linearLayout9.setOrientation(0);
        linearLayout9.setGravity(16);
        linearLayout9.addView(horizontalScrollView, new LinearLayout.LayoutParams(0, -2, 1.0f));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams2.topMargin = px(8.0f);
        linearLayout.addView(linearLayout9, layoutParams2);
        TextView text6 = text("Награды — только облик: рамка портрета, цвет ника, звание. Нажмите на открытую, чтобы надеть", 10.0f, -6515068, false);
        text6.setGravity(17);
        linearLayout.addView(text6, new LinearLayout.LayoutParams(-1, -2));
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        setScreen(frameLayout);
    }

    /* renamed from: lambda$renderSeason$127$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11199lambda$renderSeason$127$rustalkertsSocialPage(JSONObject jSONObject, View view) {
        confirm("Пропуск сталкера на " + jSONObject.optString("name") + ": все 50 наград облика — рамки, цвета ника, звания. Силы в игре не даёт. Цена — " + ShopPage.fmt(jSONObject.optInt("price", 299)) + " жетонов", "Купить", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda171
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11198lambda$renderSeason$126$rustalkertsSocialPage();
            }
        });
    }

    /* renamed from: lambda$renderSeason$126$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11198lambda$renderSeason$126$rustalkertsSocialPage() {
        call(true, "season", SocialApi.body("buy", true, "w", ShopApi.wallet(this.ctx)), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda207
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m11197lambda$renderSeason$125$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$renderSeason$125$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11197lambda$renderSeason$125$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null) {
            toast("Нет связи с сервером", false);
            return;
        }
        if (!reply.ok()) {
            toast(SocialApi.error(reply), false);
            return;
        }
        if (reply.body.has("balance")) {
            long optLong = reply.body.optLong("balance");
            this.balance = optLong;
            this.top.balance = optLong;
            this.top.invalidate();
        }
        JSONObject optJSONObject = reply.body.optJSONObject("season");
        if (optJSONObject != null) {
            this.seasonData = optJSONObject;
        }
        toast("Пропуск сталкера ваш — награды открыты", true);
        renderSeason();
    }

    /* renamed from: lambda$renderSeason$128$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11200lambda$renderSeason$128$rustalkertsSocialPage(JSONObject jSONObject, Set set, String str, View view) {
        rewardTap(jSONObject, true, true, set.contains(str));
    }

    /* renamed from: lambda$renderSeason$129$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11201lambda$renderSeason$129$rustalkertsSocialPage(JSONObject jSONObject, boolean z, Set set, Set set2, View view) {
        rewardTap(jSONObject, z, set.contains(jSONObject.optString("id")), set2.contains(jSONObject.optString("id")));
    }

    /* renamed from: lambda$renderSeason$130$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11202lambda$renderSeason$130$rustalkertsSocialPage(JSONObject jSONObject, boolean z, Set set, Set set2, View view) {
        rewardTap(jSONObject, z, set.contains(jSONObject.optString("id")), set2.contains(jSONObject.optString("id")));
    }

    private void rewardTap(final JSONObject jSONObject, boolean z, boolean z2, final boolean z3) {
        String optString = jSONObject.optString("name");
        final String optString2 = jSONObject.optString("kind");
        StringBuilder sb = "frame".equals(optString2) ? new StringBuilder("Рамка «") : "color".equals(optString2) ? new StringBuilder("Цвет ника «") : new StringBuilder("Звание «");
        sb.append(optString);
        sb.append("»");
        String sb2 = sb.toString();
        if (this.me == null) {
            toast("Создайте сталкера, чтобы проходить путь", false);
            return;
        }
        if (!z || !z2) {
            toast(sb2 + " — откроется на этом уровне" + (z ? "" : " (платная ветка — с Пропуском сталкера)"), false);
            return;
        }
        confirm(sb2, z3 ? "Снять" : "Надеть", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda386
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11220lambda$rewardTap$133$rustalkertsSocialPage(optString2, z3, jSONObject);
            }
        });
    }

    /* renamed from: lambda$rewardTap$133$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11220lambda$rewardTap$133$rustalkertsSocialPage(String str, final boolean z, JSONObject jSONObject) {
        JSONObject jSONObject2 = new JSONObject();
        try {
            jSONObject2.put(str, z ? JSONObject.NULL : jSONObject.optString("id"));
        } catch (Exception unused) {
        }
        call(true, "season", SocialApi.body("equip", jSONObject2), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda268
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m11219lambda$rewardTap$132$rustalkertsSocialPage(z, reply);
            }
        });
    }

    /* renamed from: lambda$rewardTap$132$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11219lambda$rewardTap$132$rustalkertsSocialPage(boolean z, ShopApi.Reply reply) {
        if (reply == null) {
            toast("Нет связи с сервером", false);
            return;
        }
        if (!reply.ok()) {
            toast(SocialApi.error(reply), false);
            return;
        }
        try {
            this.seasonData.put("equip", reply.body.optJSONObject("equip"));
        } catch (Exception unused) {
        }
        toast(z ? "Снято" : "Надето — облик видят все", true);
        this.slAt = 0L;
        loadMe(true);
        renderSeason();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildLeague() {
        this.tab = 2;
        if (this.me == null) {
            m11081lambda$openLive$151$rustalkertsSocialPage();
            return;
        }
        if (this.leagueData == null) {
            setLoading("Подсаживаюсь к костру…");
        } else {
            renderLeague();
        }
        call(false, "league?id=" + this.me.optString("id"), null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda485
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10898lambda$buildLeague$134$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$buildLeague$134$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10898lambda$buildLeague$134$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply != null && reply.ok()) {
            this.leagueData = reply.body;
            renderLeague();
        } else if (this.leagueData == null) {
            setError(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), new SocialPage$$ExternalSyntheticLambda326(this));
        }
    }

    private void renderLeague() {
        LinearLayout linearLayout;
        String str;
        String str2;
        JSONObject jSONObject = this.leagueData;
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setBackground(new HubViews.Panel(this.ctx, false));
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_league_bg));
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        layoutParams.setMargins(px(1.0f), px(1.0f), px(1.0f), px(1.0f));
        frameLayout.addView(imageView, layoutParams);
        int i = this.ctx.getResources().getDisplayMetrics().widthPixels;
        int optInt = jSONObject.optInt("tier");
        int optInt2 = jSONObject.optInt("up", TAB_COOP);
        int optInt3 = jSONObject.optInt("down", 5);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(px(22.0f), px(10.0f), px(10.0f), px(10.0f));
        ImageView imageView2 = new ImageView(this.ctx);
        imageView2.setImageBitmap(SocialArt.res(this.ctx, "sc_rk" + Math.min(TAB_COOP, optInt + 1)));
        linearLayout2.addView(imageView2, new LinearLayout.LayoutParams(px(70.0f), px(70.0f)));
        TextView text = text("ЛИГА У КОСТРА", 10.0f, -1006284, true);
        text.setLetterSpacing(0.2f);
        linearLayout2.addView(text);
        TextView text2 = text(jSONObject.optString("tierName").toUpperCase(SocialViews.RU), 24.0f, -1186094, true);
        text2.setLetterSpacing(0.08f);
        text2.setShadowLayer(px(8.0f), 0.0f, 0.0f, -16777216);
        linearLayout2.addView(text2);
        JSONObject optJSONObject = jSONObject.optJSONObject("week");
        linearLayout2.addView(text("До конца недели " + until(Math.max(60L, optJSONObject == null ? 0L : (optJSONObject.optLong("end") - System.currentTimeMillis()) / 1000)), 11.0f, -2304574, false));
        TextView text3 = text("Первые " + optInt2 + " — в лигу выше, последние " + optInt3 + " — ниже. Место — по опыту за неделю в любой из игр", 10.5f, -6515068, false);
        text3.setPadding(0, px(8.0f), 0, 0);
        linearLayout2.addView(text3);
        JSONObject optJSONObject2 = jSONObject.optJSONObject("last");
        if (optJSONObject2 != null) {
            String optString = optJSONObject2.optString("moved");
            TextView text4 = text("Прошлая неделя: " + optJSONObject2.optInt("place") + " место · " + ("up".equals(optString) ? "повышение ↑" : "down".equals(optString) ? "понижение ↓" : "остались"), 10.5f, "up".equals(optString) ? -8397946 : "down".equals(optString) ? -30096 : -13702, true);
            text4.setPadding(0, px(6.0f), 0, 0);
            linearLayout2.addView(text4);
        }
        JSONObject optJSONObject3 = jSONObject.optJSONObject("prizes");
        if (optJSONObject3 != null) {
            JSONArray optJSONArray = optJSONObject3.optJSONArray("list");
            JSONObject optJSONObject4 = optJSONObject3.optJSONObject("me");
            if (optJSONArray == null || optJSONArray.length() == 0) {
                str = "Призы недели — с лиги Опытных";
            } else {
                str = "Призы недели: " + prizeList(optJSONArray) + " " + tokensWord(optJSONArray.optLong(optJSONArray.length() - 1));
            }
            TextView text5 = text(str, 11.0f, -13702, true);
            text5.setPadding(0, px(6.0f), 0, 0);
            linearLayout2.addView(text5);
            if (optJSONObject4 != null && optJSONArray != null && optJSONArray.length() > 0) {
                if (optJSONObject4.optLong("tokens") > 0) {
                    str2 = "Вы в призах: +" + ShopPage.fmt(optJSONObject4.optLong("tokens"));
                } else if (optJSONObject3.optInt("active") < optJSONObject3.optInt("minActive")) {
                    str2 = "В группе нужно " + optJSONObject3.optInt("minActive") + " сталкеров с опытом";
                } else if (!optJSONObject4.optBoolean("ok")) {
                    str2 = "Для приза: сыграть " + hoursMin(optJSONObject4.optLong("needPlay", 7200L)) + " за неделю, профилю " + optJSONObject4.optInt("needDays", TAB_COOP) + " дней";
                } else if (optJSONObject4.optLong("gap") > 0) {
                    str2 = "До приза — " + ShopPage.fmt(optJSONObject4.optLong("gap")) + " опыта";
                } else {
                    str2 = "";
                }
                if (!str2.isEmpty()) {
                    linearLayout2.addView(text(str2, 10.5f, optJSONObject4.optLong("tokens") > 0 ? -8397946 : -2304574, optJSONObject4.optLong("tokens") > 0));
                }
            }
            TextView text6 = text("ПРИЗОВОЙ ФОНД  ›", 11.0f, -1006284, true);
            text6.setLetterSpacing(0.1f);
            text6.setPadding(0, px(6.0f), 0, px(2.0f));
            text6.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda478
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11186lambda$renderLeague$135$rustalkertsSocialPage(view);
                }
            });
            pressable(text6);
            linearLayout2.addView(text6);
        }
        ScrollView scroll = scroll(linearLayout2);
        scroll.setFillViewport(true);
        float f = i;
        frameLayout.addView(scroll, new FrameLayout.LayoutParams(Math.min(px(300.0f), (int) (0.34f * f)), -1, 8388611));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        linearLayout3.setBackground(new HubViews.Panel(this.ctx, false, -669904368, -402126841));
        linearLayout3.setPadding(px(8.0f), px(6.0f), px(8.0f), px(6.0f));
        JSONArray optJSONArray2 = jSONObject.optJSONArray("group");
        int length = optJSONArray2 == null ? 0 : optJSONArray2.length();
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(1);
        int i2 = 0;
        int i3 = 0;
        while (i2 < length) {
            JSONObject optJSONObject5 = optJSONArray2.optJSONObject(i2);
            int i4 = i2 + 1;
            boolean optBoolean = optJSONObject5.optBoolean("me");
            if (optBoolean) {
                i3 = i2;
            }
            int i5 = (i4 > optInt2 || optInt >= 5) ? (i4 <= length - optInt3 || i4 <= optInt2 || optInt <= 0) ? 0 : 719343676 : 710922344;
            JSONArray jSONArray = optJSONArray2;
            LinearLayout linearLayout5 = new LinearLayout(this.ctx);
            linearLayout5.setOrientation(0);
            linearLayout5.setGravity(16);
            float f2 = f;
            int i6 = optInt;
            int i7 = length;
            linearLayout5.setPadding(px(8.0f), px(3.0f), px(10.0f), px(3.0f));
            HubViews.Panel panel = new HubViews.Panel(this.ctx, optBoolean, 0, 0);
            if (i5 != 0) {
                panel.tint(i5);
            }
            linearLayout5.setBackground(panel);
            linearLayout5.addView(text(String.valueOf(i4), 12.0f, i4 <= 3 ? -13702 : -6515068, true), new LinearLayout.LayoutParams(px(24.0f), -2));
            linearLayout5.addView(SocialViews.avatarOf(this.ctx, 1, optJSONObject5), new LinearLayout.LayoutParams(px(28.0f), px(28.0f)));
            TextView text7 = text(optBoolean ? "Вы" : optJSONObject5.optString("nick"), 12.5f, HubViews.nickColor(optJSONObject5, -1186094), true);
            text7.setSingleLine(true);
            text7.setEllipsize(TextUtils.TruncateAt.END);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams2.leftMargin = px(8.0f);
            linearLayout5.addView(text7, layoutParams2);
            linearLayout5.addView(text(ShopPage.fmt(optJSONObject5.optLong("xp")) + " оп.", 11.5f, -1186094, false));
            if (optJSONObject5.optLong("prize") > 0) {
                linearLayout = linearLayout4;
                linearLayout5.addView(prizeTag(optJSONObject5.optLong("prize")), lpLeft(TAB_CONTRACTS));
            } else {
                linearLayout = linearLayout4;
            }
            final String optString2 = optJSONObject5.optString("id");
            if (!optBoolean) {
                linearLayout5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda479
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        SocialPage.this.m11188lambda$renderLeague$137$rustalkertsSocialPage(optString2, view);
                    }
                });
                pressable(linearLayout5);
            }
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams3.topMargin = px(2.0f);
            linearLayout.addView(linearLayout5, layoutParams3);
            linearLayout4 = linearLayout;
            i2 = i4;
            optJSONArray2 = jSONArray;
            length = i7;
            f = f2;
            optInt = i6;
        }
        float f3 = f;
        final LinearLayout linearLayout6 = linearLayout4;
        if (length == 0) {
            linearLayout6.addView(empty("Сыграйте на этой неделе — и вы сядете к костру"));
        }
        final ScrollView scroll2 = scroll(linearLayout6);
        final int max = Math.max(0, i3 - 3);
        scroll2.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda480
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.lambda$renderLeague$138(linearLayout6, max, scroll2);
            }
        });
        linearLayout3.addView(scroll2, new LinearLayout.LayoutParams(-1, -1));
        FrameLayout.LayoutParams layoutParams4 = new FrameLayout.LayoutParams(Math.min(px(420.0f), (int) (0.5f * f3)), -1, 8388613);
        layoutParams4.setMargins(0, px(8.0f), px(8.0f), px(8.0f));
        frameLayout.addView(linearLayout3, layoutParams4);
        setScreen(frameLayout);
    }

    /* renamed from: lambda$renderLeague$135$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11186lambda$renderLeague$135$rustalkertsSocialPage(View view) {
        go(this.prizeScreen);
    }

    /* renamed from: lambda$renderLeague$137$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11188lambda$renderLeague$137$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda153
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11187lambda$renderLeague$136$rustalkertsSocialPage(str);
            }
        });
    }

    static /* synthetic */ void lambda$renderLeague$138(LinearLayout linearLayout, int i, ScrollView scrollView) {
        if (linearLayout.getChildCount() > i) {
            scrollView.scrollTo(0, linearLayout.getChildAt(i).getTop());
        }
    }

    private SharedPreferences guidePrefs() {
        return this.ctx.getSharedPreferences("social_guide", 0);
    }

    private View legendCard() {
        final JSONObject optJSONObject = this.zone.optJSONObject("legendDay");
        if (optJSONObject == null) {
            return null;
        }
        LegendCard legendCard = new LegendCard(this.ctx);
        legendCard.set(optJSONObject);
        JSONArray optJSONArray = optJSONObject.optJSONArray("slots");
        if (optJSONArray == null || optJSONArray.length() <= 0) {
            legendCard.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda287
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11029lambda$legendCard$140$rustalkertsSocialPage(optJSONObject, view);
                }
            });
            return legendCard;
        }
        legendCard.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda286
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11028lambda$legendCard$139$rustalkertsSocialPage(view);
            }
        });
        return legendCard;
    }

    /* renamed from: lambda$legendCard$139$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11028lambda$legendCard$139$rustalkertsSocialPage(View view) {
        go(this.legendsScreen);
    }

    /* renamed from: lambda$legendCard$140$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11029lambda$legendCard$140$rustalkertsSocialPage(JSONObject jSONObject, View view) {
        toast("Раз в день легендарный кровосос выходит на охоту за одним сталкером в игре: его видно по красному свету, он втрое крепче. Убей за час — " + ShopPage.fmt(jSONObject.optInt("reward", 1000)) + " жетонов на баланс магазина. Охоту видят все: плашкой в игре и в эфире. Переключатель справа — участвовать или нет.", true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildLegends() {
        String str;
        this.tab = 0;
        if (this.legendsData == null) {
            setLoading("Ищу легенды Зоны…");
        } else {
            renderLegends();
        }
        JSONObject jSONObject = this.me;
        if (jSONObject != null) {
            str = "?me=" + jSONObject.optString("id");
        } else {
            str = "";
        }
        call(false, "legends" + str, null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda130
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10899lambda$buildLegends$141$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$buildLegends$141$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10899lambda$buildLegends$141$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply != null && reply.ok()) {
            this.legendsData = reply.body;
            renderLegends();
        } else if (this.legendsData == null) {
            setError(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), new SocialPage$$ExternalSyntheticLambda103(this));
        }
    }

    private View legendFace(String str, int i, int i2, int i3) {
        Legends.FaceView faceView = new Legends.FaceView(this.ctx, str, i, i2);
        float f = i3;
        faceView.setLayoutParams(new LinearLayout.LayoutParams(px(f), px(f)));
        return faceView;
    }

    private View legendPerson(JSONObject jSONObject, String str, int i, int i2) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        float f = i2;
        linearLayout.addView(SocialViews.avatarOf(this.ctx, 1, jSONObject), new LinearLayout.LayoutParams(px(f), px(f)));
        TextView text = text(jSONObject.optString("nick"), 12.5f, HubViews.nickColor(jSONObject, -1186094), true);
        text.setSingleLine(true);
        text.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout.addView(text, lpLeftWeighted(TAB_COOP));
        if (str != null) {
            linearLayout.addView(text(str, 11.5f, i, true), lpLeft(TAB_CONTRACTS));
        }
        final String optString = jSONObject.optString("id");
        if (!optString.isEmpty()) {
            linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda163
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11031lambda$legendPerson$143$rustalkertsSocialPage(optString, view);
                }
            });
            pressable(linearLayout);
        }
        return linearLayout;
    }

    /* renamed from: lambda$legendPerson$143$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11031lambda$legendPerson$143$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda500
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11030lambda$legendPerson$142$rustalkertsSocialPage(str);
            }
        });
    }

    /* renamed from: lambda$new$144$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11079lambda$new$144$rustalkertsSocialPage() {
        m10880lambda$buildFallenWall$145$rustalkertsSocialPage(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: buildFallenWall, reason: merged with bridge method [inline-methods] */
    public void m10880lambda$buildFallenWall$145$rustalkertsSocialPage(final boolean z) {
        String str;
        this.tab = 0;
        setLoading(z ? "Открываю «Книгу павших»…" : "Иду к стене павших…");
        String str2 = z ? "fallen?book=0" : "fallen?g=all";
        JSONObject jSONObject = this.me;
        if (jSONObject != null) {
            str = "&me=" + jSONObject.optString("id");
        } else {
            str = "";
        }
        call(false, str2 + str, null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda430
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10881lambda$buildFallenWall$146$rustalkertsSocialPage(z, reply);
            }
        });
    }

    /* renamed from: lambda$buildFallenWall$146$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10881lambda$buildFallenWall$146$rustalkertsSocialPage(final boolean z, ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            setError(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda230
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m10880lambda$buildFallenWall$145$rustalkertsSocialPage(z);
                }
            });
            return;
        }
        FallenWall fallenWall = new FallenWall(this.ctx, new AnonymousClass14(), z);
        fallenWall.setData(reply.body.optJSONArray("list"), reply.body.optJSONObject("summary"));
        setScreen(scroll(fallenWall));
    }

    /* renamed from: ru.stalker.ts.SocialPage$14, reason: invalid class name */
    class AnonymousClass14 implements FallenWall.Host {
        AnonymousClass14() {
        }

        @Override // ru.stalker.ts.FallenWall.Host
        public void honor(final JSONObject jSONObject, final Runnable runnable) {
            if (SocialPage.this.me == null) {
                SocialPage.this.toast("Сначала заведи профиль сталкера", false);
            } else {
                SocialPage.this.call(true, "fallen", SocialApi.body("action", "honor", "fallen", jSONObject.optString("id")), new Reply() { // from class: ru.stalker.ts.SocialPage$14$$ExternalSyntheticLambda0
                    @Override // ru.stalker.ts.SocialPage.Reply
                    public final void done(ShopApi.Reply reply) {
                        SocialPage.AnonymousClass14.this.m11258lambda$honor$0$rustalkertsSocialPage$14(jSONObject, runnable, reply);
                    }
                });
            }
        }

        /* renamed from: lambda$honor$0$ru-stalker-ts-SocialPage$14, reason: not valid java name */
        /* synthetic */ void m11258lambda$honor$0$rustalkertsSocialPage$14(JSONObject jSONObject, Runnable runnable, ShopApi.Reply reply) {
            if (reply == null || !reply.ok()) {
                SocialPage.this.toast(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), false);
                return;
            }
            try {
                jSONObject.put("honored", true);
                jSONObject.put("honors", reply.body.optInt("honors", jSONObject.optInt("honors") + 1));
            } catch (JSONException unused) {
            }
            SocialPage.this.toast("Ты почтил память сталкера " + jSONObject.optString("nick"), true);
            runnable.run();
        }

        /* renamed from: lambda$openProfile$1$ru-stalker-ts-SocialPage$14, reason: not valid java name */
        /* synthetic */ void m11260lambda$openProfile$1$rustalkertsSocialPage$14(String str) {
            SocialPage.this.m11234lambda$showTop$290$rustalkertsSocialPage(str);
        }

        @Override // ru.stalker.ts.FallenWall.Host
        public void openProfile(final String str) {
            SocialPage.this.go(new Runnable() { // from class: ru.stalker.ts.SocialPage$14$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.AnonymousClass14.this.m11260lambda$openProfile$1$rustalkertsSocialPage$14(str);
                }
            });
        }

        /* renamed from: lambda$openBook$2$ru-stalker-ts-SocialPage$14, reason: not valid java name */
        /* synthetic */ void m11259lambda$openBook$2$rustalkertsSocialPage$14() {
            SocialPage.this.m10880lambda$buildFallenWall$145$rustalkertsSocialPage(true);
        }

        @Override // ru.stalker.ts.FallenWall.Host
        public void openBook() {
            SocialPage.this.go(new Runnable() { // from class: ru.stalker.ts.SocialPage$14$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.AnonymousClass14.this.m11259lambda$openBook$2$rustalkertsSocialPage$14();
                }
            });
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    private void renderLegends() {
        String str;
        int i;
        String str2;
        JSONArray jSONArray;
        String str3;
        JSONObject jSONObject;
        boolean z;
        int i2;
        TextView text;
        int i3;
        char c;
        String str4;
        int i4;
        String str5;
        LinearLayout linearLayout;
        long j;
        JSONObject jSONObject2 = this.legendsData;
        long currentTimeMillis = System.currentTimeMillis();
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(10.0f);
        FrameLayout panel = panel();
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(1);
        linearLayout4.setPadding(px(12.0f), px(9.0f), px(12.0f), px(9.0f));
        HubViews.Panel panel2 = new HubViews.Panel(this.ctx, true, -535293424, -401930233);
        panel2.tint(820326955);
        linearLayout4.setBackground(panel2);
        TextView text2 = text("СТЕНА ПАВШИХ  ›", 14.0f, -30088, true);
        text2.setLetterSpacing(0.1f);
        linearLayout4.addView(text2);
        linearLayout4.addView(text("Сталкеры, которых за сутки забрали легенды. Почти их память свечой", 10.5f, -7567756, false));
        linearLayout4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda114
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11189lambda$renderLegends$147$rustalkertsSocialPage(view);
            }
        });
        pressable(linearLayout4);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.bottomMargin = px(8.0f);
        linearLayout3.addView(linearLayout4, layoutParams2);
        JSONArray optJSONArray = jSONObject2.optJSONArray("alive");
        linearLayout3.addView(header("Живые легенды", (optJSONArray == null || optJSONArray.length() <= 0) ? null : String.valueOf(optJSONArray.length())));
        if (optJSONArray == null || optJSONArray.length() == 0) {
            TextView text3 = text("Сейчас в Зоне нет живых легенд. Новые выходят каждый вечер по часам ниже", 11.5f, -7567756, false);
            text3.setPadding(0, px(4.0f), 0, px(4.0f));
            linearLayout3.addView(text3);
        }
        int i5 = 0;
        while (true) {
            str = "victims";
            if (optJSONArray == null || i5 >= optJSONArray.length()) {
                break;
            }
            JSONObject optJSONObject = optJSONArray.optJSONObject(i5);
            String kind = Legends.kind(optJSONObject);
            boolean equals = "planned".equals(optJSONObject.optString("state"));
            int optInt = optJSONObject.optInt("victims");
            long j2 = currentTimeMillis;
            LinearLayout linearLayout5 = new LinearLayout(this.ctx);
            linearLayout5.setOrientation(0);
            linearLayout5.setGravity(16);
            JSONArray jSONArray2 = optJSONArray;
            int i6 = i5;
            linearLayout5.setPadding(px(6.0f), px(6.0f), px(8.0f), px(6.0f));
            HubViews.Panel panel3 = new HubViews.Panel(this.ctx, true, -534573040, -401733881);
            panel3.tint(652554795);
            linearLayout5.setBackground(panel3);
            linearLayout5.addView(legendFace(kind, equals ? 2 : 0, optInt, 58));
            LinearLayout linearLayout6 = new LinearLayout(this.ctx);
            linearLayout6.setOrientation(1);
            TextView text4 = text(Legends.up(kind), 14.0f, -30088, true);
            text4.setLetterSpacing(0.1f);
            linearLayout6.addView(text4);
            JSONObject optJSONObject2 = optJSONObject.optJSONObject("target");
            if (equals) {
                str5 = "ищет первую жертву";
            } else if (optJSONObject2 != null) {
                str5 = "охотится на " + optJSONObject2.optString("nick");
            } else {
                str5 = "бродит по Зоне, ищет цель";
            }
            TextView text5 = text(str5, 12.0f, -1186094, optJSONObject2 != null);
            text5.setSingleLine(true);
            text5.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout6.addView(text5);
            long optLong = optJSONObject.optLong("born");
            StringBuilder sb = new StringBuilder();
            sb.append(optInt > 0 ? Legends.victims(optInt) : "ещё никого не убил");
            if (optJSONObject.optInt("escapes") > 0) {
                sb.append(" · ушёл ");
                sb.append(optJSONObject.optInt("escapes"));
                sb.append(" ");
                j = optLong;
                linearLayout = linearLayout2;
                sb.append(SocialViews.plural(optJSONObject.optInt("escapes"), "раз", "раза", "раз"));
            } else {
                linearLayout = linearLayout2;
                j = optLong;
            }
            if (j > 0) {
                sb.append(" · живёт ");
                sb.append(Legends.life(j2 - j));
            }
            TextView text6 = text(sb.toString(), 10.5f, -7567756, false);
            text6.setSingleLine(true);
            text6.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout6.addView(text6);
            linearLayout5.addView(linearLayout6, lpLeftWeighted(8));
            if (!optJSONObject.optString("atText").isEmpty()) {
                linearLayout5.addView(text(optJSONObject.optString("atText"), 11.0f, -4607590, true), lpLeft(4));
            }
            if (optJSONObject2 != null && !optJSONObject2.optString("id").isEmpty()) {
                final String optString = optJSONObject2.optString("id");
                linearLayout5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda115
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        SocialPage.this.m11191lambda$renderLegends$149$rustalkertsSocialPage(optString, view);
                    }
                });
                pressable(linearLayout5);
            }
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams3.topMargin = px(5.0f);
            linearLayout3.addView(linearLayout5, layoutParams3);
            i5 = i6 + 1;
            currentTimeMillis = j2;
            optJSONArray = jSONArray2;
            linearLayout2 = linearLayout;
        }
        long j3 = currentTimeMillis;
        LinearLayout linearLayout7 = linearLayout2;
        JSONArray optJSONArray2 = jSONObject2.optJSONArray("slots");
        String str6 = "killed";
        String str7 = "";
        if (optJSONArray2 != null && optJSONArray2.length() > 0) {
            linearLayout3.addView(header("Часы выхода", "МСК"), layoutParams);
            int i7 = 0;
            while (i7 < optJSONArray2.length()) {
                JSONObject optJSONObject3 = optJSONArray2.optJSONObject(i7);
                String kind2 = Legends.kind(optJSONObject3);
                String optString2 = optJSONObject3.optString("state");
                LinearLayout linearLayout8 = new LinearLayout(this.ctx);
                linearLayout8.setOrientation(0);
                linearLayout8.setGravity(16);
                JSONArray jSONArray3 = optJSONArray2;
                int i8 = i7;
                String str8 = str7;
                FrameLayout frameLayout = panel;
                linearLayout8.setPadding(px(2.0f), px(3.0f), px(4.0f), px(3.0f));
                String optString3 = optJSONObject3.optString("atText");
                if (optString3.isEmpty()) {
                    optString3 = Legends.hm(optJSONObject3.optLong("at"));
                }
                linearLayout8.addView(text(optString3, 13.0f, -13702, true), new LinearLayout.LayoutParams(px(46.0f), -2));
                if ("alive".equals(optString2)) {
                    i3 = 0;
                } else {
                    i3 = "killed".equals(optString2) ? 1 : 2;
                }
                linearLayout8.addView(legendFace(kind2, i3, 0, 30));
                linearLayout8.addView(text(Legends.cap(kind2), 12.5f, -1186094, true), lpLeftWeighted(8));
                optString2.hashCode();
                switch (optString2.hashCode()) {
                    case -1131353987:
                        if (optString2.equals("killed")) {
                            c = 0;
                            break;
                        }
                        c = 65535;
                        break;
                    case -123173735:
                        if (optString2.equals("canceled")) {
                            c = 1;
                            break;
                        }
                        c = 65535;
                        break;
                    case 109935:
                        if (optString2.equals("off")) {
                            c = 2;
                            break;
                        }
                        c = 65535;
                        break;
                    case 92903629:
                        if (optString2.equals("alive")) {
                            c = 3;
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
                        String nickOf = Legends.nickOf(optJSONObject3, "killer");
                        str4 = nickOf.isEmpty() ? "убит" : "убит: " + nickOf;
                        i4 = -15510;
                        break;
                    case 1:
                        str4 = "не нашёл цель";
                        i4 = -7567756;
                        break;
                    case 2:
                        str4 = "выключен";
                        i4 = -7567756;
                        break;
                    case 3:
                        str4 = "бродит" + (optJSONObject3.optInt("victims") > 0 ? " · " + Legends.victimsShort(optJSONObject3.optInt("victims")) : str8);
                        i4 = -30088;
                        break;
                    default:
                        str4 = optJSONObject3.optLong("at") > j3 ? "в " + Legends.hm(optJSONObject3.optLong("at")) : "ждёт";
                        i4 = -4607590;
                        break;
                }
                TextView text7 = text(str4, 11.0f, i4, "alive".equals(optString2) || "killed".equals(optString2));
                text7.setSingleLine(true);
                text7.setEllipsize(TextUtils.TruncateAt.END);
                linearLayout8.addView(text7, lpLeft(TAB_CONTRACTS));
                linearLayout3.addView(linearLayout8);
                i7 = i8 + 1;
                optJSONArray2 = jSONArray3;
                str7 = str8;
                panel = frameLayout;
            }
        }
        String str9 = str7;
        FrameLayout frameLayout2 = panel;
        JSONObject optJSONObject4 = jSONObject2.optJSONObject("me");
        if (optJSONObject4 != null) {
            linearLayout3.addView(header("Мои итоги", null), layoutParams);
            LinearLayout linearLayout9 = new LinearLayout(this.ctx);
            linearLayout9.setOrientation(0);
            String[][] strArr = {new String[]{ShopPage.fmt(optJSONObject4.optLong("kills")), "убил легенд"}, new String[]{"+" + ShopPage.fmt(optJSONObject4.optLong("tokens")), "жетонов"}, new String[]{ShopPage.fmt(optJSONObject4.optLong("faced")), "встреч"}, new String[]{ShopPage.fmt(optJSONObject4.optLong("deaths")), "погиб"}};
            for (int i9 = 0; i9 < 4; i9++) {
                String[] strArr2 = strArr[i9];
                LinearLayout linearLayout10 = new LinearLayout(this.ctx);
                linearLayout10.setOrientation(1);
                linearLayout10.setGravity(1);
                linearLayout10.setPadding(0, px(5.0f), 0, px(5.0f));
                linearLayout10.setBackground(new HubViews.Panel(this.ctx, false, -535094762, -401468912));
                linearLayout10.addView(text(strArr2[0], 17.0f, strArr2[1].equals("жетонов") ? -13702 : -1186094, true));
                linearLayout10.addView(text(strArr2[1], 9.5f, -7567756, false));
                LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                layoutParams4.rightMargin = px(4.0f);
                linearLayout9.addView(linearLayout10, layoutParams4);
            }
            linearLayout3.addView(linearLayout9);
        }
        linearLayout3.addView(header("Как это устроено", null), layoutParams);
        TextView text8 = text("Каждый вечер по часам выше выходит легендарный монстр и охотится на одного сталкера в игре. Его видно по красному свету, он втрое крепче, чужие пули его почти не берут — только твои. Убил сталкера или тот не успел за " + jSONObject2.optInt("huntMin", 60) + " мин — монстр идёт к следующему и копит жертвы, пока кто-нибудь его не убьёт. Убийца получает +" + ShopPage.fmt(jSONObject2.optInt("reward", 1000)) + " жетонов на баланс магазина. Переключатель на главной сообщества — участвовать или нет.", 11.0f, -3159884, false);
        text8.setPadding(0, px(3.0f), 0, 0);
        linearLayout3.addView(text8);
        frameLayout2.addView(scroll(linearLayout3));
        linearLayout7.addView(frameLayout2, new LinearLayout.LayoutParams(0, -1, 1.1f));
        FrameLayout panel4 = panel();
        LinearLayout linearLayout11 = new LinearLayout(this.ctx);
        linearLayout11.setOrientation(1);
        JSONArray optJSONArray3 = jSONObject2.optJSONArray("fallen");
        linearLayout11.addView(header("Павшие легенды", null));
        if (optJSONArray3 == null || optJSONArray3.length() == 0) {
            TextView text9 = text("Ещё ни одна легенда не пала. Стань первым, кто её убьёт", 11.5f, -7567756, false);
            text9.setPadding(0, px(4.0f), 0, 0);
            linearLayout11.addView(text9);
        }
        int i10 = 0;
        while (optJSONArray3 != null && i10 < optJSONArray3.length()) {
            JSONObject optJSONObject5 = optJSONArray3.optJSONObject(i10);
            String kind3 = Legends.kind(optJSONObject5);
            JSONArray optJSONArray4 = optJSONObject5.optJSONArray(str);
            int length = optJSONArray4 == null ? 0 : optJSONArray4.length();
            LinearLayout linearLayout12 = new LinearLayout(this.ctx);
            linearLayout12.setOrientation(0);
            JSONArray jSONArray4 = optJSONArray3;
            int i11 = i10;
            String str10 = str;
            linearLayout12.setPadding(px(6.0f), px(6.0f), px(8.0f), px(7.0f));
            String str11 = str6;
            linearLayout12.setBackground(new HubViews.Panel(this.ctx, false, -535094762, -401468912));
            linearLayout12.addView(legendFace(kind3, 1, length, 52));
            LinearLayout linearLayout13 = new LinearLayout(this.ctx);
            linearLayout13.setOrientation(1);
            LinearLayout linearLayout14 = new LinearLayout(this.ctx);
            linearLayout14.setOrientation(0);
            linearLayout14.setGravity(16);
            TextView text10 = text(Legends.up(kind3), 12.5f, -15510, true);
            text10.setLetterSpacing(0.1f);
            LinearLayout.LayoutParams layoutParams5 = layoutParams;
            linearLayout14.addView(text10, new LinearLayout.LayoutParams(0, -2, 1.0f));
            if (optJSONObject5.optLong("killedAt") > 0) {
                linearLayout14.addView(text(Legends.dayHm(optJSONObject5.optLong("killedAt")), 10.5f, -7567756, false));
            }
            linearLayout13.addView(linearLayout14);
            JSONObject optJSONObject6 = optJSONObject5.optJSONObject("killer");
            String optString4 = optJSONObject5.optString("weapon");
            boolean z2 = (optString4.isEmpty() || "null".equals(optString4)) ? false : true;
            int optInt2 = optJSONObject5.optInt("tokens");
            if (optJSONObject6 != null) {
                z = z2;
                LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams6.topMargin = px(3.0f);
                linearLayout13.addView(legendPerson(optJSONObject6, optInt2 > 0 ? "+" + ShopPage.fmt(optInt2) : null, -13702, 22), layoutParams6);
            } else {
                z = z2;
            }
            StringBuilder sb2 = new StringBuilder();
            if (z) {
                sb2.append("оружие: ");
                sb2.append(optString4);
            }
            if (optJSONObject5.optLong("lifeMs") > 0) {
                sb2.append(sb2.length() > 0 ? " · " : str9);
                sb2.append("жил ");
                sb2.append(Legends.life(optJSONObject5.optLong("lifeMs")));
            }
            String optString5 = optJSONObject5.optString("place");
            if (!optString5.isEmpty()) {
                sb2.append(sb2.length() > 0 ? " · " : str9);
                sb2.append(optString5);
            }
            if (sb2.length() > 0) {
                TextView text11 = text(sb2.toString(), 10.5f, -3159884, false);
                text11.setPadding(0, px(3.0f), 0, 0);
                linearLayout13.addView(text11);
            }
            if (length > 0) {
                StringBuilder sb3 = new StringBuilder("До гибели — ");
                sb3.append(Legends.victimsShort(length));
                sb3.append(": ");
                int i12 = 0;
                while (i12 < length) {
                    sb3.append(i12 > 0 ? ", " : str9);
                    sb3.append(optJSONArray4.optJSONObject(i12).optString("nick"));
                    i12++;
                }
                i2 = 0;
                text = text(sb3.toString(), 10.5f, -30088, false);
            } else {
                i2 = 0;
                text = text("Пал на первой же охоте — без жертв", 10.5f, -7567756, false);
            }
            text.setPadding(i2, px(2.0f), i2, i2);
            linearLayout13.addView(text);
            linearLayout12.addView(linearLayout13, lpLeftWeighted(8));
            LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams7.topMargin = px(5.0f);
            linearLayout11.addView(linearLayout12, layoutParams7);
            i10 = i11 + 1;
            optJSONArray3 = jSONArray4;
            str = str10;
            str6 = str11;
            layoutParams = layoutParams5;
        }
        String str12 = str6;
        ViewGroup.LayoutParams layoutParams8 = layoutParams;
        String str13 = str;
        panel4.addView(scroll(linearLayout11));
        LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(0, -1, 1.3f);
        layoutParams9.leftMargin = px(8.0f);
        linearLayout7.addView(panel4, layoutParams9);
        FrameLayout panel5 = panel();
        LinearLayout linearLayout15 = new LinearLayout(this.ctx);
        linearLayout15.setOrientation(1);
        linearLayout15.addView(header("Охотники", null));
        JSONArray optJSONArray5 = jSONObject2.optJSONArray("hunters");
        if (optJSONArray5 == null || optJSONArray5.length() == 0) {
            i = -7567756;
            linearLayout15.addView(text("Пока никто не убил легенду", 11.5f, -7567756, false));
        } else {
            i = -7567756;
        }
        JSONObject jSONObject3 = this.me;
        String optString6 = jSONObject3 != null ? jSONObject3.optString("id") : str9;
        int i13 = 0;
        while (optJSONArray5 != null && i13 < optJSONArray5.length()) {
            JSONObject optJSONObject7 = optJSONArray5.optJSONObject(i13);
            LinearLayout linearLayout16 = new LinearLayout(this.ctx);
            linearLayout16.setOrientation(0);
            linearLayout16.setGravity(16);
            linearLayout16.setPadding(px(4.0f), px(3.0f), px(4.0f), px(3.0f));
            if (optString6.equals(optJSONObject7.optString("id"))) {
                HubViews.Panel panel6 = new HubViews.Panel(this.ctx, true, 0, 0);
                panel6.tint(821077300);
                linearLayout16.setBackground(panel6);
            }
            int i14 = i13 + 1;
            TextView text12 = text(String.valueOf(i14), 13.0f, i13 == 0 ? -15510 : i13 < 3 ? -1006284 : i, true);
            text12.setGravity(17);
            linearLayout16.addView(text12, new LinearLayout.LayoutParams(px(20.0f), -2));
            JSONObject optJSONObject8 = optJSONObject7.optJSONObject("kinds");
            SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
            String[] strArr3 = Legends.KINDS;
            int length2 = strArr3.length;
            int i15 = 0;
            while (i15 < length2) {
                String str14 = strArr3[i15];
                int optInt3 = optJSONObject8 == null ? 0 : optJSONObject8.optInt(str14);
                if (optInt3 <= 0) {
                    jSONArray = optJSONArray5;
                    str3 = optString6;
                    jSONObject = optJSONObject8;
                } else {
                    jSONArray = optJSONArray5;
                    int length3 = spannableStringBuilder.length();
                    str3 = optString6;
                    spannableStringBuilder.append((CharSequence) "● ");
                    jSONObject = optJSONObject8;
                    spannableStringBuilder.setSpan(new ForegroundColorSpan(Legends.color(str14)), length3, spannableStringBuilder.length(), 0);
                    spannableStringBuilder.append((CharSequence) String.valueOf(optInt3)).append((CharSequence) "  ");
                }
                i15++;
                optJSONArray5 = jSONArray;
                optString6 = str3;
                optJSONObject8 = jSONObject;
            }
            JSONArray jSONArray5 = optJSONArray5;
            String str15 = optString6;
            int optInt4 = optJSONObject7.optInt("kills");
            StringBuilder sb4 = new StringBuilder();
            sb4.append(optInt4);
            linearLayout16.addView(legendPerson(optJSONObject7, sb4.toString(), -15510, 24), new LinearLayout.LayoutParams(0, -2, 1.0f));
            if (spannableStringBuilder.length() > 0) {
                str2 = str9;
                TextView text13 = text(str2, 10.0f, -3159884, true);
                text13.setText(spannableStringBuilder);
                linearLayout16.addView(text13, lpLeft(TAB_CONTRACTS));
            } else {
                str2 = str9;
            }
            linearLayout15.addView(linearLayout16);
            str9 = str2;
            i13 = i14;
            optJSONArray5 = jSONArray5;
            optString6 = str15;
            i = -7567756;
        }
        String str16 = str9;
        linearLayout15.addView(header("Монстры", null), layoutParams8);
        JSONArray optJSONArray6 = jSONObject2.optJSONArray("monsters");
        int i16 = 0;
        while (optJSONArray6 != null && i16 < optJSONArray6.length()) {
            JSONObject optJSONObject9 = optJSONArray6.optJSONObject(i16);
            String kind4 = Legends.kind(optJSONObject9);
            LinearLayout linearLayout17 = new LinearLayout(this.ctx);
            linearLayout17.setOrientation(0);
            linearLayout17.setGravity(16);
            linearLayout17.setPadding(0, px(3.0f), 0, px(3.0f));
            linearLayout17.addView(legendFace(kind4, 2, 0, 36));
            LinearLayout linearLayout18 = new LinearLayout(this.ctx);
            linearLayout18.setOrientation(1);
            linearLayout18.addView(text(Legends.cap(kind4), 12.5f, -1186094, true));
            int optInt5 = optJSONObject9.optInt("lives");
            String str17 = str12;
            int optInt6 = optJSONObject9.optInt(str17);
            JSONArray jSONArray6 = optJSONArray6;
            String str18 = str13;
            int optInt7 = optJSONObject9.optInt(str18);
            String str19 = str16;
            int optInt8 = optJSONObject9.optInt("record");
            int i17 = i16;
            linearLayout18.addView(text("выходил " + optInt5 + " · убит " + optInt6 + " · жертв " + optInt7, 10.5f, -3159884, false));
            if (optInt8 > 0) {
                String optString7 = optJSONObject9.optString("recordNick");
                linearLayout18.addView(text("рекорд: " + Legends.victimsShort(optInt8) + " у одной легенды" + (optString7.isEmpty() ? str19 : " · остановил " + optString7), 10.0f, -30088, false));
            }
            linearLayout17.addView(linearLayout18, lpLeftWeighted(8));
            linearLayout15.addView(linearLayout17);
            i16 = i17 + 1;
            str13 = str18;
            str12 = str17;
            optJSONArray6 = jSONArray6;
            str16 = str19;
        }
        JSONArray optJSONArray7 = jSONObject2.optJSONArray("fallenPlayers");
        if (optJSONArray7 != null && optJSONArray7.length() > 0) {
            linearLayout15.addView(header("Чаще всех погибали", null), layoutParams8);
            for (int i18 = 0; i18 < optJSONArray7.length(); i18++) {
                JSONObject optJSONObject10 = optJSONArray7.optJSONObject(i18);
                LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams10.topMargin = px(3.0f);
                int optInt9 = optJSONObject10.optInt("deaths");
                linearLayout15.addView(legendPerson(optJSONObject10, optInt9 + " " + SocialViews.plural(optInt9, "раз", "раза", "раз"), -30088, 22), layoutParams10);
            }
        }
        panel5.addView(scroll(linearLayout15));
        LinearLayout.LayoutParams layoutParams11 = new LinearLayout.LayoutParams(0, -1, 1.0f);
        layoutParams11.leftMargin = px(8.0f);
        linearLayout7.addView(panel5, layoutParams11);
        setScreen(linearLayout7);
    }

    /* renamed from: lambda$renderLegends$147$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11189lambda$renderLegends$147$rustalkertsSocialPage(View view) {
        go(this.fallenScreen);
    }

    /* renamed from: lambda$renderLegends$149$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11191lambda$renderLegends$149$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda62
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11190lambda$renderLegends$148$rustalkertsSocialPage(str);
            }
        });
    }

    private View liveStrip() {
        String str;
        LiveArt.Plate size = new LiveArt.Plate(this.ctx, this.liveAlert > 0 ? "red" : "amber", "ЖИВЫЕ СТАЛКЕРЫ").icon("radio").size(15.0f);
        int i = this.liveAlert;
        if (i > 0) {
            str = "новое: " + i + " — тебя ищут";
        } else {
            str = "двойники настоящих игроков";
        }
        size.sub = str;
        size.pulse = this.liveAlert > 0;
        size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda420
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11032lambda$liveStrip$150$rustalkertsSocialPage(view);
            }
        });
        return size;
    }

    /* renamed from: lambda$liveStrip$150$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11032lambda$liveStrip$150$rustalkertsSocialPage(View view) {
        openLive();
    }

    /* renamed from: ru.stalker.ts.SocialPage$15, reason: invalid class name */
    class AnonymousClass15 implements LivePage.Host {
        AnonymousClass15() {
        }

        @Override // ru.stalker.ts.LivePage.Host
        public void close() {
            SocialPage.this.closeLive();
        }

        @Override // ru.stalker.ts.LivePage.Host
        public void openDossier(final String str) {
            if (SocialPage.this.live != null && SocialPage.this.live.view().getParent() != null) {
                SocialPage.this.root.removeView(SocialPage.this.live.view());
            }
            SocialPage.this.go(new Runnable() { // from class: ru.stalker.ts.SocialPage$15$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.AnonymousClass15.this.m11261lambda$openDossier$0$rustalkertsSocialPage$15(str);
                }
            });
            SocialPage socialPage = SocialPage.this;
            socialPage.liveReturnDepth = socialPage.stack.size();
        }

        /* renamed from: lambda$openDossier$0$ru-stalker-ts-SocialPage$15, reason: not valid java name */
        /* synthetic */ void m11261lambda$openDossier$0$rustalkertsSocialPage$15(String str) {
            SocialPage.this.m11234lambda$showTop$290$rustalkertsSocialPage(str);
        }

        @Override // ru.stalker.ts.LivePage.Host
        public File shopDir() {
            return SocialPage.this.host.shopDir();
        }

        @Override // ru.stalker.ts.LivePage.Host
        public Bitmap icon(String str) {
            return (Bitmap) SocialPage.this.icons.get(str);
        }
    }

    private void openLive() {
        if (this.me == null) {
            go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda474
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11081lambda$openLive$151$rustalkertsSocialPage();
                }
            });
            return;
        }
        if (this.live == null) {
            this.live = new LivePage(this.ctx, new AnonymousClass15());
        }
        loadIcons();
        if (this.live.view().getParent() == null) {
            this.root.addView(this.live.view(), new FrameLayout.LayoutParams(-1, -1));
        }
        this.live.open();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void closeLive() {
        LivePage livePage = this.live;
        if (livePage != null && livePage.view().getParent() != null) {
            this.root.removeView(this.live.view());
        }
        this.liveAlert = 0;
        if (this.current != this.hubScreen || this.zone == null) {
            return;
        }
        renderHub();
    }

    private View guideStrip() {
        boolean z = guidePrefs().getBoolean("seen", false);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        HubViews.Panel panel = new HubViews.Panel(this.ctx, !z);
        if (!z) {
            panel.tint(861917288);
        }
        linearLayout.setBackground(panel);
        linearLayout.setPadding(px(10.0f), 0, px(10.0f), 0);
        TextView text = text("?", 15.0f, z ? -13702 : -16053495, true);
        text.setGravity(17);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        if (z) {
            gradientDrawable.setStroke(Math.max(1, px(1.5f)), -13702);
        } else {
            gradientDrawable.setColor(-8397946);
        }
        text.setBackground(gradientDrawable);
        linearLayout.addView(text, new LinearLayout.LayoutParams(px(24.0f), px(24.0f)));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        TextView text2 = text("КАК ВСЁ УСТРОЕНО", 11.0f, z ? -1186094 : -3868742, true);
        text2.setLetterSpacing(0.12f);
        linearLayout2.addView(text2);
        TextView text3 = text("путеводитель: что здесь и где заработать", 9.5f, -4607590, false);
        fitLine(text3, 7.0f);
        linearLayout2.addView(text3);
        linearLayout.addView(linearLayout2, lpLeftWeighted(9));
        linearLayout.addView(text("›", 18.0f, -13702, true));
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda36
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10998lambda$guideStrip$152$rustalkertsSocialPage(view);
            }
        });
        pressable(linearLayout);
        return linearLayout;
    }

    /* renamed from: lambda$guideStrip$152$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10998lambda$guideStrip$152$rustalkertsSocialPage(View view) {
        go(this.guideScreen);
    }

    private View guideSquare() {
        boolean z = guidePrefs().getBoolean("seen", false);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(17);
        HubViews.Panel panel = new HubViews.Panel(this.ctx, !z);
        if (!z) {
            panel.tint(861917288);
        }
        linearLayout.setBackground(panel);
        TextView text = text("?", 15.0f, z ? -13702 : -16053495, true);
        text.setGravity(17);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        if (z) {
            gradientDrawable.setStroke(Math.max(1, px(1.5f)), -13702);
        } else {
            gradientDrawable.setColor(-8397946);
        }
        text.setBackground(gradientDrawable);
        linearLayout.addView(text, new LinearLayout.LayoutParams(px(24.0f), px(24.0f)));
        TextView text2 = text("ГАЙД", 9.5f, z ? -1186094 : -3868742, true);
        text2.setLetterSpacing(0.1f);
        text2.setSingleLine(true);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.topMargin = px(3.0f);
        linearLayout.addView(text2, layoutParams);
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda213
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10997lambda$guideSquare$153$rustalkertsSocialPage(view);
            }
        });
        pressable(linearLayout);
        return linearLayout;
    }

    /* renamed from: lambda$guideSquare$153$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10997lambda$guideSquare$153$rustalkertsSocialPage(View view) {
        go(this.guideScreen);
    }

    private LinearLayout.LayoutParams lpLeftWeighted(int i) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.leftMargin = px(i);
        return layoutParams;
    }

    private CharSequence guideMd(String str) {
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        String[] split = str.split("\\*\\*", -1);
        for (int i = 0; i < split.length; i++) {
            int length = spannableStringBuilder.length();
            spannableStringBuilder.append((CharSequence) split[i]);
            if (i % 2 == 1 && spannableStringBuilder.length() > length) {
                spannableStringBuilder.setSpan(new StyleSpan(1), length, spannableStringBuilder.length(), 0);
                spannableStringBuilder.setSpan(new ForegroundColorSpan(-13702), length, spannableStringBuilder.length(), 0);
            }
        }
        return spannableStringBuilder;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildGuide() {
        this.tab = 0;
        guidePrefs().edit().putBoolean("seen", true).apply();
        if (this.guideData == null) {
            setLoading("Открываю путеводитель…");
        } else {
            renderGuide();
        }
        call(false, "guide", null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda513
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10891lambda$buildGuide$154$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$buildGuide$154$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10891lambda$buildGuide$154$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply != null && reply.ok()) {
            this.guideData = reply.body;
            renderGuide();
        } else if (this.guideData == null) {
            setError(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), new SocialPage$$ExternalSyntheticLambda80(this));
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void renderGuide() {
        int i;
        JSONArray optJSONArray = this.guideData.optJSONArray("chapters");
        int i2 = 0;
        int length = optJSONArray == null ? 0 : optJSONArray.length();
        if (length == 0) {
            setError("Путеводитель появится с обновлением сервера", null);
            return;
        }
        this.guideSel = Math.max(0, Math.min(length - 1, this.guideSel));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        FrameLayout panel = panel();
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        boolean z = true;
        linearLayout2.setOrientation(1);
        TextView text = text(this.guideData.optString("title", "Путеводитель").toUpperCase(SocialViews.RU), 10.5f, -1006284, true);
        text.setLetterSpacing(0.16f);
        text.setPadding(px(2.0f), 0, 0, px(6.0f));
        linearLayout2.addView(text);
        final int i3 = 0;
        while (i3 < length) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i3);
            boolean z2 = i3 == this.guideSel ? z : i2;
            LinearLayout linearLayout3 = new LinearLayout(this.ctx);
            linearLayout3.setOrientation(i2);
            linearLayout3.setGravity(16);
            linearLayout3.setPadding(px(7.0f), px(5.0f), px(7.0f), px(5.0f));
            HubViews.Panel panel2 = new HubViews.Panel(this.ctx, z2, i2, i2);
            if (z2 != 0) {
                panel2.tint(811585640);
            }
            linearLayout3.setBackground(panel2);
            ImageView imageView = new ImageView(this.ctx);
            Bitmap res = SocialArt.res(this.ctx, optJSONObject.optString("icon"));
            if (res != null) {
                imageView.setImageBitmap(res);
            }
            imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
            linearLayout3.addView(imageView, new LinearLayout.LayoutParams(px(26.0f), px(26.0f)));
            LinearLayout linearLayout4 = new LinearLayout(this.ctx);
            linearLayout4.setOrientation(1);
            int i4 = i3 + 1;
            TextView text2 = text(i4 + ". " + optJSONObject.optString("title"), 12.0f, z2 != 0 ? -3868742 : -1186094, true);
            text2.setSingleLine(true);
            text2.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout4.addView(text2);
            TextView text3 = text(optJSONObject.optString("short"), 9.5f, -6515068, false);
            text3.setSingleLine(true);
            text3.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout4.addView(text3);
            linearLayout3.addView(linearLayout4, lpLeftWeighted(8));
            linearLayout3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda140
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11175lambda$renderGuide$155$rustalkertsSocialPage(i3, view);
                }
            });
            pressable(linearLayout3);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.bottomMargin = px(2.0f);
            linearLayout2.addView(linearLayout3, layoutParams);
            i3 = i4;
            i2 = 0;
            z = true;
        }
        panel.addView(scroll(linearLayout2));
        linearLayout.addView(panel, new LinearLayout.LayoutParams(Math.min(px(240.0f), (int) (this.ctx.getResources().getDisplayMetrics().widthPixels * 0.27f)), -1));
        JSONObject optJSONObject2 = optJSONArray.optJSONObject(this.guideSel);
        FrameLayout panel3 = panel();
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        linearLayout5.setOrientation(1);
        linearLayout5.addView(guideBanner(optJSONObject2), new LinearLayout.LayoutParams(-1, px(128.0f)));
        JSONArray optJSONArray2 = optJSONObject2.optJSONArray("blocks");
        for (int i5 = 0; optJSONArray2 != null && i5 < optJSONArray2.length(); i5++) {
            View guideBlock = guideBlock(optJSONArray2.optJSONObject(i5));
            if (guideBlock != null) {
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams2.topMargin = px(10.0f);
                linearLayout5.addView(guideBlock, layoutParams2);
            }
        }
        int i6 = this.guideSel;
        if (i6 + 1 < length) {
            JSONObject optJSONObject3 = optJSONArray.optJSONObject(i6 + 1);
            SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Дальше: " + optJSONObject3.optString("title") + "  ›", false);
            plate.textDp = 12.0f;
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda141
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11176lambda$renderGuide$156$rustalkertsSocialPage(view);
                }
            });
            i = -1;
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, px(40.0f));
            layoutParams3.topMargin = px(16.0f);
            linearLayout5.addView(plate, layoutParams3);
        } else {
            i = -1;
        }
        panel3.addView(scroll(linearLayout5));
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, i, 1.0f);
        layoutParams4.leftMargin = px(8.0f);
        linearLayout.addView(panel3, layoutParams4);
        setScreen(linearLayout);
    }

    /* renamed from: lambda$renderGuide$155$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11175lambda$renderGuide$155$rustalkertsSocialPage(int i, View view) {
        if (this.guideSel != i) {
            this.guideSel = i;
            renderGuide();
        }
    }

    /* renamed from: lambda$renderGuide$156$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11176lambda$renderGuide$156$rustalkertsSocialPage(View view) {
        this.guideSel++;
        renderGuide();
    }

    private View guideBanner(JSONObject jSONObject) {
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        ImageView imageView = new ImageView(this.ctx) { // from class: ru.stalker.ts.SocialPage.16
            final Path clip = new Path();

            @Override // android.widget.ImageView, android.view.View
            protected void onDraw(Canvas canvas) {
                this.clip.reset();
                this.clip.addRoundRect(0.0f, 0.0f, getWidth(), getHeight(), SocialPage.this.px(6.0f), SocialPage.this.px(6.0f), Path.Direction.CW);
                canvas.save();
                canvas.clipPath(this.clip);
                super.onDraw(canvas);
                canvas.restore();
            }
        };
        Bitmap res = SocialArt.res(this.ctx, jSONObject.optString("art"));
        if (res != null) {
            imageView.setImageBitmap(res);
        }
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        frameLayout.addView(imageView, new FrameLayout.LayoutParams(-1, -1));
        View view = new View(this.ctx);
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-267711735, -1727329527, 537594633});
        gradientDrawable.setCornerRadius(px(6.0f));
        view.setBackground(gradientDrawable);
        frameLayout.addView(view, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(16);
        linearLayout.setPadding(px(16.0f), px(10.0f), px(16.0f), px(10.0f));
        TextView text = text(("Глава " + (this.guideSel + 1)).toUpperCase(SocialViews.RU), 10.0f, -1006284, true);
        text.setLetterSpacing(0.2f);
        linearLayout.addView(text);
        TextView text2 = text(jSONObject.optString("title"), 24.0f, -1186094, true);
        text2.setShadowLayer(px(8.0f), 0.0f, 0.0f, -16777216);
        linearLayout.addView(text2);
        TextView text3 = text(jSONObject.optString("short"), 12.0f, -2304574, false);
        text3.setShadowLayer(px(6.0f), 0.0f, 0.0f, -16777216);
        linearLayout.addView(text3);
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        return frameLayout;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    private View guideBlock(JSONObject jSONObject) {
        char c;
        if (jSONObject == null) {
            return null;
        }
        String optString = jSONObject.optString("t");
        optString.hashCode();
        switch (optString.hashCode()) {
            case 104:
                if (optString.equals("h")) {
                    c = 0;
                    break;
                }
                c = 65535;
                break;
            case 112:
                if (optString.equals("p")) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case 3304:
                if (optString.equals("go")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case 104387:
                if (optString.equals("img")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case 114843:
                if (optString.equals("tip")) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 3105752:
                if (optString.equals("earn")) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case 3317596:
                if (optString.equals("lead")) {
                    c = 6;
                    break;
                }
                c = 65535;
                break;
            case 3322014:
                if (optString.equals("list")) {
                    c = 7;
                    break;
                }
                c = 65535;
                break;
            case 109761319:
                if (optString.equals("steps")) {
                    c = '\b';
                    break;
                }
                c = 65535;
                break;
            default:
                c = 65535;
                break;
        }
        int i = -13702;
        float f = 12.0f;
        switch (c) {
            case 1:
                TextView text = text("", 12.5f, -3159884, false);
                text.setText(guideMd(jSONObject.optString("text")));
                text.setLineSpacing(px(2.0f), 1.0f);
                break;
            case 2:
                final Runnable guideTarget = guideTarget(jSONObject.optString("to"));
                if (guideTarget != null) {
                    SocialViews.Plate plate = new SocialViews.Plate(this.ctx, jSONObject.optString("label") + "  ›", true);
                    plate.textDp = 13.0f;
                    plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda134
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            guideTarget.run();
                        }
                    });
                    plate.setLayoutParams(new LinearLayout.LayoutParams(-1, px(42.0f)));
                    FrameLayout frameLayout = new FrameLayout(this.ctx);
                    frameLayout.addView(plate, new FrameLayout.LayoutParams(-1, px(42.0f)));
                    break;
                }
                break;
            case 3:
                LinearLayout linearLayout = new LinearLayout(this.ctx);
                linearLayout.setOrientation(1);
                ImageView imageView = new ImageView(this.ctx);
                Bitmap res = SocialArt.res(this.ctx, jSONObject.optString("res"));
                if (res != null) {
                    imageView.setImageBitmap(res);
                    imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
                    linearLayout.addView(imageView, new LinearLayout.LayoutParams(-1, px(150.0f)));
                    if (!jSONObject.optString("caption").isEmpty()) {
                        TextView text2 = text(jSONObject.optString("caption"), 11.0f, -6515068, false);
                        text2.setPadding(0, px(4.0f), 0, 0);
                        linearLayout.addView(text2);
                        break;
                    }
                }
                break;
            case 4:
                LinearLayout linearLayout2 = new LinearLayout(this.ctx);
                linearLayout2.setOrientation(0);
                linearLayout2.setPadding(px(12.0f), px(9.0f), px(12.0f), px(9.0f));
                HubViews.Panel panel = new HubViews.Panel(this.ctx, true, -535094762, -401468912);
                panel.tint(653305140);
                linearLayout2.setBackground(panel);
                TextView text3 = text("!", 16.0f, -16053495, true);
                text3.setGravity(17);
                GradientDrawable gradientDrawable = new GradientDrawable();
                gradientDrawable.setShape(1);
                gradientDrawable.setColor(-13702);
                text3.setBackground(gradientDrawable);
                linearLayout2.addView(text3, new LinearLayout.LayoutParams(px(24.0f), px(24.0f)));
                TextView text4 = text("", 12.5f, -1186094, false);
                text4.setText(guideMd(jSONObject.optString("text")));
                linearLayout2.addView(text4, lpLeftWeighted(10));
                break;
            case 5:
                LinearLayout linearLayout3 = new LinearLayout(this.ctx);
                linearLayout3.setOrientation(1);
                linearLayout3.setBackground(new HubViews.Panel(this.ctx, false, -535094762, -401468912));
                linearLayout3.setPadding(px(12.0f), px(8.0f), px(12.0f), px(6.0f));
                LinearLayout linearLayout4 = new LinearLayout(this.ctx);
                linearLayout4.setOrientation(0);
                linearLayout4.setGravity(16);
                ImageView imageView2 = new ImageView(this.ctx);
                imageView2.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_coins));
                linearLayout4.addView(imageView2, new LinearLayout.LayoutParams(px(18.0f), px(18.0f)));
                TextView text5 = text(jSONObject.optString("title").toUpperCase(SocialViews.RU), 10.5f, -1006284, true);
                text5.setLetterSpacing(0.12f);
                linearLayout4.addView(text5, lpLeftWeighted(TAB_CONTRACTS));
                linearLayout3.addView(linearLayout4);
                JSONArray optJSONArray = jSONObject.optJSONArray("rows");
                for (int i2 = 0; optJSONArray != null && i2 < optJSONArray.length(); i2++) {
                    JSONArray optJSONArray2 = optJSONArray.optJSONArray(i2);
                    if (optJSONArray2 != null) {
                        View view = new View(this.ctx);
                        view.setBackgroundColor(451468480);
                        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, Math.max(1, px(1.0f)));
                        layoutParams.topMargin = px(5.0f);
                        linearLayout3.addView(view, layoutParams);
                        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
                        linearLayout5.setOrientation(0);
                        linearLayout5.setGravity(16);
                        linearLayout5.setPadding(0, px(5.0f), 0, 0);
                        linearLayout5.addView(text(optJSONArray2.optString(0), 12.5f, -1186094, false), new LinearLayout.LayoutParams(0, -2, 1.0f));
                        String optString2 = optJSONArray2.optString(1);
                        TextView text6 = text(optString2, 12.5f, optString2.startsWith("+") || optString2.matches("[0-9 ×%…+−,.]+") ? -8397946 : -13702, true);
                        text6.setGravity(8388613);
                        linearLayout5.addView(text6, lpLeft(10));
                        linearLayout3.addView(linearLayout5);
                    }
                }
                break;
            case TAB_CONTRACTS /* 6 */:
                TextView text7 = text("", 14.0f, -1186094, false);
                text7.setText(guideMd(jSONObject.optString("text")));
                text7.setLineSpacing(px(2.0f), 1.0f);
                break;
            case TAB_COOP /* 7 */:
                LinearLayout linearLayout6 = new LinearLayout(this.ctx);
                linearLayout6.setOrientation(1);
                JSONArray optJSONArray3 = jSONObject.optJSONArray("items");
                for (int i3 = 0; optJSONArray3 != null && i3 < optJSONArray3.length(); i3++) {
                    JSONObject optJSONObject = optJSONArray3.optJSONObject(i3);
                    LinearLayout linearLayout7 = new LinearLayout(this.ctx);
                    linearLayout7.setOrientation(0);
                    linearLayout7.setGravity(16);
                    linearLayout7.setPadding(px(10.0f), px(7.0f), px(10.0f), px(7.0f));
                    linearLayout7.setBackground(new HubViews.Panel(this.ctx, false, -535094762, -401468912));
                    ImageView imageView3 = new ImageView(this.ctx);
                    Bitmap res2 = SocialArt.res(this.ctx, optJSONObject.optString("icon"));
                    if (res2 != null) {
                        imageView3.setImageBitmap(res2);
                    }
                    imageView3.setScaleType(ImageView.ScaleType.FIT_CENTER);
                    linearLayout7.addView(imageView3, new LinearLayout.LayoutParams(px(34.0f), px(34.0f)));
                    LinearLayout linearLayout8 = new LinearLayout(this.ctx);
                    linearLayout8.setOrientation(1);
                    TextView text8 = text("", 13.0f, -1186094, true);
                    text8.setText(guideMd(optJSONObject.optString("title")));
                    linearLayout8.addView(text8);
                    String optString3 = optJSONObject.optString("text");
                    if (!optString3.isEmpty()) {
                        TextView text9 = text("", 11.5f, -4607590, false);
                        text9.setText(guideMd(optString3));
                        linearLayout8.addView(text9);
                    }
                    linearLayout7.addView(linearLayout8, lpLeftWeighted(10));
                    LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
                    if (i3 > 0) {
                        layoutParams2.topMargin = px(4.0f);
                    }
                    linearLayout6.addView(linearLayout7, layoutParams2);
                }
            case '\b':
                LinearLayout linearLayout9 = new LinearLayout(this.ctx);
                linearLayout9.setOrientation(1);
                JSONArray optJSONArray4 = jSONObject.optJSONArray("items");
                int i4 = 0;
                while (optJSONArray4 != null && i4 < optJSONArray4.length()) {
                    LinearLayout linearLayout10 = new LinearLayout(this.ctx);
                    linearLayout10.setOrientation(0);
                    int i5 = i4 + 1;
                    TextView text10 = text(String.valueOf(i5), f, i, true);
                    text10.setGravity(17);
                    GradientDrawable gradientDrawable2 = new GradientDrawable();
                    gradientDrawable2.setShape(1);
                    gradientDrawable2.setStroke(Math.max(1, px(1.5f)), i);
                    gradientDrawable2.setColor(808066572);
                    text10.setBackground(gradientDrawable2);
                    linearLayout10.addView(text10, new LinearLayout.LayoutParams(px(24.0f), px(24.0f)));
                    TextView text11 = text("", 12.5f, -3159884, false);
                    text11.setText(guideMd(optJSONArray4.optString(i4)));
                    text11.setPadding(0, px(2.0f), 0, 0);
                    linearLayout10.addView(text11, lpLeftWeighted(10));
                    LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
                    if (i4 > 0) {
                        layoutParams3.topMargin = px(7.0f);
                    }
                    linearLayout9.addView(linearLayout10, layoutParams3);
                    i4 = i5;
                    i = -13702;
                    f = 12.0f;
                }
        }
        return null;
    }

    private Runnable guideTarget(String str) {
        str.hashCode();
        switch (str) {
            case "league":
                if (this.me == null) {
                    return null;
                }
                return new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda20
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m10999lambda$guideTarget$158$rustalkertsSocialPage();
                    }
                };
            case "photos":
                return new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda22
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m11011lambda$guideTarget$170$rustalkertsSocialPage();
                    }
                };
            case "prizes":
                return new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda23
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m11000lambda$guideTarget$159$rustalkertsSocialPage();
                    }
                };
            case "season":
                if (this.me == null) {
                    return null;
                }
                return new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda24
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m11001lambda$guideTarget$160$rustalkertsSocialPage();
                    }
                };
            case "friends":
                return new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda31
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m11009lambda$guideTarget$168$rustalkertsSocialPage();
                    }
                };
            case "contracts":
                return new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda25
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m11002lambda$guideTarget$161$rustalkertsSocialPage();
                    }
                };
            case "mp":
                return new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda30
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m11008lambda$guideTarget$167$rustalkertsSocialPage();
                    }
                };
            case "top":
                return new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda21
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m11010lambda$guideTarget$169$rustalkertsSocialPage();
                    }
                };
            case "war":
                return new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda27
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m11004lambda$guideTarget$163$rustalkertsSocialPage();
                    }
                };
            case "legends":
                return new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda29
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m11006lambda$guideTarget$165$rustalkertsSocialPage();
                    }
                };
            case "clans":
                return new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda26
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m11003lambda$guideTarget$162$rustalkertsSocialPage();
                    }
                };
            case "emission":
                return new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda28
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m11005lambda$guideTarget$164$rustalkertsSocialPage();
                    }
                };
            default:
                return null;
        }
    }

    /* renamed from: lambda$guideTarget$158$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10999lambda$guideTarget$158$rustalkertsSocialPage() {
        go(this.leagueScreen);
    }

    /* renamed from: lambda$guideTarget$159$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11000lambda$guideTarget$159$rustalkertsSocialPage() {
        go(this.prizeScreen);
    }

    /* renamed from: lambda$guideTarget$160$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11001lambda$guideTarget$160$rustalkertsSocialPage() {
        go(this.seasonHub);
    }

    /* renamed from: lambda$guideTarget$161$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11002lambda$guideTarget$161$rustalkertsSocialPage() {
        m11078lambda$new$0$rustalkertsSocialPage(TAB_CONTRACTS);
    }

    /* renamed from: lambda$guideTarget$162$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11003lambda$guideTarget$162$rustalkertsSocialPage() {
        m11078lambda$new$0$rustalkertsSocialPage(4);
    }

    /* renamed from: lambda$guideTarget$163$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11004lambda$guideTarget$163$rustalkertsSocialPage() {
        go(this.warScreen);
    }

    /* renamed from: lambda$guideTarget$164$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11005lambda$guideTarget$164$rustalkertsSocialPage() {
        go(this.emissionScreen);
    }

    /* renamed from: lambda$guideTarget$165$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11006lambda$guideTarget$165$rustalkertsSocialPage() {
        go(this.legendsScreen);
    }

    /* renamed from: lambda$guideTarget$166$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11007lambda$guideTarget$166$rustalkertsSocialPage() {
        buildMpTop(false);
    }

    /* renamed from: lambda$guideTarget$167$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11008lambda$guideTarget$167$rustalkertsSocialPage() {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda98
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11007lambda$guideTarget$166$rustalkertsSocialPage();
            }
        });
    }

    /* renamed from: lambda$guideTarget$168$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11009lambda$guideTarget$168$rustalkertsSocialPage() {
        m11078lambda$new$0$rustalkertsSocialPage(3);
    }

    /* renamed from: lambda$guideTarget$169$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11010lambda$guideTarget$169$rustalkertsSocialPage() {
        m11078lambda$new$0$rustalkertsSocialPage(2);
    }

    /* renamed from: lambda$guideTarget$170$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11011lambda$guideTarget$170$rustalkertsSocialPage() {
        this.photoMine = false;
        this.photoData = null;
        go(this.photoScreen);
    }

    private static String tokensWord(long j) {
        return SocialViews.plural(j, "жетон", "жетона", "жетонов");
    }

    private static String hoursMin(long j) {
        String str;
        long max = Math.max(0L, j) / 60;
        long j2 = max / 60;
        long j3 = max % 60;
        if (j2 <= 0) {
            return j3 + " мин";
        }
        if (j3 > 0) {
            str = " " + j3 + " мин";
        } else {
            str = "";
        }
        return j2 + " ч" + str;
    }

    private static String prizeList(JSONArray jSONArray) {
        StringBuilder sb = new StringBuilder();
        int i = 0;
        while (jSONArray != null && i < jSONArray.length()) {
            sb.append(i > 0 ? " · " : "");
            sb.append(ShopPage.fmt(jSONArray.optLong(i)));
            i++;
        }
        return sb.toString();
    }

    private static String prizeTitle(JSONObject jSONObject) {
        String str;
        JSONObject optJSONObject = jSONObject.optJSONObject("data");
        if (optJSONObject == null) {
            optJSONObject = new JSONObject();
        }
        if ("season".equals(jSONObject.optString("kind"))) {
            return jSONObject.optInt("place", 1) + " место · «" + optJSONObject.optString("title") + "» · " + optJSONObject.optString("name");
        }
        if ("clan".equals(jSONObject.optString("kind"))) {
            String optString = optJSONObject.optString("tag");
            if ("share".equals(optJSONObject.optString("how"))) {
                str = "по вкладу";
            } else {
                str = "от «" + optJSONObject.optString("from") + "»";
            }
            return "Казна клана [" + optString + "] · " + str;
        }
        return jSONObject.optInt("place", 1) + " место в лиге «" + optJSONObject.optString("name") + "»";
    }

    private long prizeOpenSum() {
        JSONObject jSONObject = this.prizeData;
        JSONArray optJSONArray = jSONObject == null ? null : jSONObject.optJSONArray("open");
        long j = 0;
        for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
            j += optJSONArray.optJSONObject(i).optLong("tokens");
        }
        return j;
    }

    private View prizeTag(long j) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_coins));
        linearLayout.addView(imageView, new LinearLayout.LayoutParams(px(14.0f), px(14.0f)));
        linearLayout.addView(text(ShopPage.fmt(j), 10.5f, -13702, true), lpLeft(2));
        return linearLayout;
    }

    private View prizeChip() {
        String fmt;
        long prizeOpenSum = prizeOpenSum();
        JSONObject jSONObject = this.prizeData;
        long optLong = jSONObject == null ? 0L : jSONObject.optLong("fund");
        if (prizeOpenSum <= 0 && optLong <= 0) {
            return null;
        }
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(17);
        linearLayout.setPadding(px(8.0f), px(2.0f), px(8.0f), px(3.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(px(6.0f));
        gradientDrawable.setColor(prizeOpenSum > 0 ? 1714462792 : 1089512756);
        gradientDrawable.setStroke(Math.max(1, px(1.0f)), prizeOpenSum > 0 ? -8397946 : -1427069644);
        linearLayout.setBackground(gradientDrawable);
        TextView text = text(prizeOpenSum > 0 ? "ЗАБРАТЬ" : "ПРИЗЫ", 8.0f, prizeOpenSum > 0 ? -3868742 : -1006284, true);
        text.setLetterSpacing(0.14f);
        linearLayout.addView(text);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_coins));
        linearLayout2.addView(imageView, new LinearLayout.LayoutParams(px(14.0f), px(14.0f)));
        if (prizeOpenSum > 0) {
            fmt = "+" + ShopPage.fmt(prizeOpenSum);
        } else {
            fmt = ShopPage.fmt(optLong);
        }
        linearLayout2.addView(text(fmt, 11.5f, prizeOpenSum <= 0 ? -13702 : -3868742, true), lpLeft(3));
        linearLayout.addView(linearLayout2);
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda503
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11113lambda$prizeChip$171$rustalkertsSocialPage(view);
            }
        });
        pressable(linearLayout);
        return linearLayout;
    }

    /* renamed from: lambda$prizeChip$171$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11113lambda$prizeChip$171$rustalkertsSocialPage(View view) {
        go(this.prizeScreen);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v11 */
    /* JADX WARN: Type inference failed for: r2v2 */
    /* JADX WARN: Type inference failed for: r2v3, types: [boolean, int] */
    private void maybePrizePopup() {
        JSONArray optJSONArray;
        if (this.prizeData == null || this.layer.getVisibility() == 0 || (optJSONArray = this.prizeData.optJSONArray("open")) == null || optJSONArray.length() == 0) {
            return;
        }
        ?? r2 = 0;
        long j = 0;
        boolean z = false;
        for (int i = 0; i < optJSONArray.length(); i++) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i);
            j += optJSONObject.optLong("tokens");
            if (this.prizeSeen.add(optJSONObject.optString("id"))) {
                z = true;
            }
        }
        if (z) {
            LinearLayout dialogBox = dialogBox("Приз недели!", null);
            int i2 = 0;
            while (i2 < optJSONArray.length() && i2 < 5) {
                JSONObject optJSONObject2 = optJSONArray.optJSONObject(i2);
                LinearLayout linearLayout = new LinearLayout(this.ctx);
                linearLayout.setOrientation(r2);
                linearLayout.setGravity(16);
                linearLayout.addView(text(prizeTitle(optJSONObject2), 13.0f, -3159884, r2), new LinearLayout.LayoutParams(r2, -2, 1.0f));
                linearLayout.addView(prizeTag(optJSONObject2.optLong("tokens")), lpLeft(8));
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
                layoutParams.topMargin = px(6.0f);
                dialogBox.addView(linearLayout, layoutParams);
                i2++;
                j = j;
                r2 = 0;
            }
            long j2 = j;
            TextView text = text("Жетоны лягут на ваш счёт — тратьте в магазине", 11.5f, -7567756, false);
            text.setPadding(0, px(8.0f), 0, 0);
            dialogBox.addView(text);
            LinearLayout linearLayout2 = new LinearLayout(this.ctx);
            linearLayout2.setOrientation(0);
            SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Позже", false);
            plate.textDp = 13.0f;
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda14
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11059lambda$maybePrizePopup$172$rustalkertsSocialPage(view);
                }
            });
            linearLayout2.addView(plate, new LinearLayout.LayoutParams(0, px(44.0f), 1.0f));
            SocialViews.Plate plate2 = new SocialViews.Plate(this.ctx, "Забрать +" + ShopPage.fmt(j2), true);
            plate2.textDp = 13.0f;
            plate2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda15
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11060lambda$maybePrizePopup$173$rustalkertsSocialPage(view);
                }
            });
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, px(44.0f), 1.3f);
            layoutParams2.leftMargin = px(8.0f);
            linearLayout2.addView(plate2, layoutParams2);
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams3.topMargin = px(14.0f);
            dialogBox.addView(linearLayout2, layoutParams3);
            showLayer(dialogBox);
        }
    }

    /* renamed from: lambda$maybePrizePopup$172$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11059lambda$maybePrizePopup$172$rustalkertsSocialPage(View view) {
        closeLayer();
    }

    /* renamed from: lambda$maybePrizePopup$173$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11060lambda$maybePrizePopup$173$rustalkertsSocialPage(View view) {
        claimPrizes(null);
    }

    private void claimPrizes(String str) {
        closeLayerQuiet();
        final JSONObject body = str == null ? SocialApi.body("action", "claim") : SocialApi.body("action", "claim", "prize", str);
        this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda394
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10950lambda$claimPrizes$175$rustalkertsSocialPage(body);
            }
        });
    }

    /* renamed from: lambda$claimPrizes$175$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10950lambda$claimPrizes$175$rustalkertsSocialPage(JSONObject jSONObject) {
        final ShopApi.Reply reply;
        try {
            reply = SocialApi.post("prizes", jSONObject);
        } catch (Exception unused) {
            reply = null;
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda395
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10949lambda$claimPrizes$174$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$claimPrizes$174$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10949lambda$claimPrizes$174$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null) {
            toast("Нет связи с сервером — призы ждут вас", false);
            return;
        }
        if (!reply.ok()) {
            toast(SocialApi.error(reply), false);
            return;
        }
        long optLong = reply.body.optLong("tokens");
        JSONArray optJSONArray = reply.body.optJSONArray("skipped");
        if (reply.body.optInt("claimed") > 0) {
            long optLong2 = reply.body.optLong("balance", this.balance);
            this.balance = optLong2;
            this.top.balance = optLong2;
            this.top.invalidate();
            toast("+" + ShopPage.fmt(optLong) + " " + tokensWord(optLong) + " на вашем счёте — тратьте в магазине", true);
        } else if (optJSONArray == null || optJSONArray.length() <= 0) {
            toast("Неполученных призов нет", false);
        } else {
            toast(optJSONArray.optJSONObject(0).optString("why"), false);
        }
        reloadPrizes();
    }

    private void reloadPrizes() {
        JSONObject jSONObject = this.me;
        final String optString = jSONObject == null ? null : jSONObject.optString("id");
        this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda127
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11121lambda$reloadPrizes$177$rustalkertsSocialPage(optString);
            }
        });
    }

    /* renamed from: lambda$reloadPrizes$177$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11121lambda$reloadPrizes$177$rustalkertsSocialPage(String str) {
        String str2;
        final ShopApi.Reply reply;
        if (str != null) {
            try {
                str2 = "?id=" + str;
            } catch (Exception unused) {
                reply = null;
            }
        } else {
            str2 = "";
        }
        reply = SocialApi.get("prizes" + str2);
        this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda424
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11120lambda$reloadPrizes$176$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$reloadPrizes$176$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11120lambda$reloadPrizes$176$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            return;
        }
        this.prizeData = reply.body;
        Runnable runnable = this.current;
        if (runnable == this.prizeScreen) {
            renderPrizes();
        } else {
            if (runnable != this.hubScreen || this.zone == null) {
                return;
            }
            renderHub();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildPrizes() {
        this.tab = 2;
        if (this.prizeData == null) {
            setLoading("Считаю призовой фонд…");
        } else {
            renderPrizes();
        }
        final int i = this.seq;
        JSONObject jSONObject = this.me;
        final String optString = jSONObject == null ? null : jSONObject.optString("id");
        this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda263
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10915lambda$buildPrizes$179$rustalkertsSocialPage(optString, i);
            }
        });
    }

    /* renamed from: lambda$buildPrizes$179$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10915lambda$buildPrizes$179$rustalkertsSocialPage(String str, final int i) {
        String str2;
        final ShopApi.Reply reply;
        final ShopApi.Reply reply2 = null;
        if (str != null) {
            try {
                str2 = "?id=" + str;
            } catch (Exception unused) {
                reply = null;
            }
        } else {
            str2 = "";
        }
        reply = SocialApi.get("prizes" + str2);
        if (str != null) {
            try {
                reply2 = SocialApi.get("league?id=" + str);
            } catch (Exception unused2) {
            }
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda173
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10914lambda$buildPrizes$178$rustalkertsSocialPage(i, reply2, reply);
            }
        });
    }

    /* renamed from: lambda$buildPrizes$178$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10914lambda$buildPrizes$178$rustalkertsSocialPage(int i, ShopApi.Reply reply, ShopApi.Reply reply2) {
        if (i != this.seq) {
            return;
        }
        if (reply != null && reply.ok()) {
            this.leagueData = reply.body;
        }
        if (reply2 == null || !reply2.ok()) {
            if (this.prizeData == null) {
                setError(reply2 == null ? "Нет связи с сервером" : SocialApi.error(reply2), new SocialPage$$ExternalSyntheticLambda276(this));
            }
        } else {
            this.prizeData = reply2.body;
            renderPrizes();
        }
    }

    private void prizeCheck(LinearLayout linearLayout, boolean z, String str) {
        TextView text = text((z ? "✓  " : "○  ") + str, 12.0f, z ? -8397946 : -2304574, z);
        text.setPadding(0, px(4.0f), 0, 0);
        linearLayout.addView(text);
    }

    private void renderPrizes() {
        int i;
        JSONObject jSONObject = this.prizeData;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        int i2 = 0;
        linearLayout.setOrientation(0);
        FrameLayout panel = panel();
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        TextView text = text("ПРИЗОВОЙ ФОНД НЕДЕЛИ", 10.5f, -1006284, true);
        text.setLetterSpacing(0.2f);
        linearLayout2.addView(text);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(0);
        int i3 = 16;
        linearLayout3.setGravity(16);
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_coins));
        linearLayout3.addView(imageView, new LinearLayout.LayoutParams(px(34.0f), px(34.0f)));
        long optLong = jSONObject.optLong("fund");
        TextView text2 = text(optLong > 0 ? ShopPage.fmt(optLong) : "—", 32.0f, -13702, true);
        text2.setShadowLayer(px(12.0f), 0.0f, 0.0f, -1997494988);
        linearLayout3.addView(text2, lpLeft(8));
        linearLayout3.addView(text(tokensWord(optLong), 13.0f, -1186094, true), lpLeft(TAB_CONTRACTS));
        linearLayout2.addView(linearLayout3);
        JSONObject optJSONObject = jSONObject.optJSONObject("week");
        linearLayout2.addView(text("Итоги — через " + until(Math.max(60L, optJSONObject == null ? 0L : (optJSONObject.optLong("end") - System.currentTimeMillis()) / 1000)) + ", в понедельник в 00:00 по Москве", 11.5f, -3159884, false));
        TextView text3 = text("Лига кланов — " + ShopPage.fmt(jSONObject.optLong("clanFund")) + " в казны кланов · лиги у костра — " + ShopPage.fmt(jSONObject.optLong("leagueFund")) + " лично сталкерам", 11.0f, -7567756, false);
        text3.setPadding(0, px(3.0f), 0, 0);
        linearLayout2.addView(text3);
        if (jSONObject.optLong("next") > 0) {
            TextView text4 = text("Фонд следующей недели уже " + ShopPage.fmt(jSONObject.optLong("next")) + " — каждая покупка в магазине его пополняет", 11.0f, -8397946, true);
            text4.setPadding(0, px(5.0f), 0, 0);
            linearLayout2.addView(text4);
        }
        JSONArray optJSONArray = jSONObject.optJSONArray("open");
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(10.0f);
        float f = 8.0f;
        float f2 = 4.0f;
        if (optJSONArray != null && optJSONArray.length() > 0) {
            long prizeOpenSum = prizeOpenSum();
            linearLayout2.addView(header("Ваши призы", "+" + ShopPage.fmt(prizeOpenSum)), layoutParams);
            int i4 = 0;
            while (i4 < optJSONArray.length()) {
                JSONObject optJSONObject2 = optJSONArray.optJSONObject(i4);
                LinearLayout linearLayout4 = new LinearLayout(this.ctx);
                linearLayout4.setOrientation(i2);
                linearLayout4.setGravity(i3);
                linearLayout4.setPadding(px(f), px(f2), px(6.0f), px(f2));
                HubViews.Panel panel2 = new HubViews.Panel(this.ctx, true, -535094762, -401468912);
                panel2.tint(710922344);
                linearLayout4.setBackground(panel2);
                LinearLayout linearLayout5 = new LinearLayout(this.ctx);
                linearLayout5.setOrientation(1);
                linearLayout5.addView(text(prizeTitle(optJSONObject2), 12.0f, -1186094, true));
                JSONArray jSONArray = optJSONArray;
                long max = Math.max(1L, (optJSONObject2.optLong("expires") - System.currentTimeMillis()) / 86400000);
                linearLayout5.addView(text("ждёт ещё " + max + " " + SocialViews.plural(max, "день", "дня", "дней"), 10.0f, -7567756, false));
                linearLayout4.addView(linearLayout5, new LinearLayout.LayoutParams(0, -2, 1.0f));
                linearLayout4.addView(prizeTag(optJSONObject2.optLong("tokens")), lpLeft(TAB_CONTRACTS));
                SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Забрать", true);
                plate.textDp = 11.0f;
                final String optString = optJSONObject2.optString("id");
                plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda371
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        SocialPage.this.m11195lambda$renderPrizes$180$rustalkertsSocialPage(optString, view);
                    }
                });
                linearLayout4.addView(plate, lpLeftSized(8, 84, 32));
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams2.topMargin = px(4.0f);
                linearLayout2.addView(linearLayout4, layoutParams2);
                i4++;
                optJSONArray = jSONArray;
                i2 = 0;
                i3 = 16;
                f = 8.0f;
                f2 = 4.0f;
            }
            if (optJSONArray.length() > 1) {
                SocialViews.Plate plate2 = new SocialViews.Plate(this.ctx, "Забрать всё +" + ShopPage.fmt(prizeOpenSum), true);
                plate2.textDp = 13.0f;
                plate2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda372
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        SocialPage.this.m11196lambda$renderPrizes$181$rustalkertsSocialPage(view);
                    }
                });
                LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, px(40.0f));
                layoutParams3.topMargin = px(6.0f);
                linearLayout2.addView(plate2, layoutParams3);
            }
        } else {
            TextView text5 = text(this.me == null ? "Создайте сталкера — и боритесь за призы" : "Неполученных призов нет. Призы за неделю появляются здесь в понедельник — заберите их на счёт", 11.5f, -7567756, false);
            text5.setPadding(0, px(10.0f), 0, 0);
            linearLayout2.addView(text5);
        }
        JSONArray optJSONArray2 = jSONObject.optJSONArray("history");
        if (optJSONArray2 != null && optJSONArray2.length() > 0) {
            linearLayout2.addView(header("Получено", null), layoutParams);
            SimpleDateFormat simpleDateFormat = new SimpleDateFormat("dd.MM", SocialViews.RU);
            for (int i5 = 0; i5 < optJSONArray2.length(); i5++) {
                JSONObject optJSONObject3 = optJSONArray2.optJSONObject(i5);
                TextView text6 = text("+" + ShopPage.fmt(optJSONObject3.optLong("tokens")) + " · " + prizeTitle(optJSONObject3) + " · " + simpleDateFormat.format(new Date(optJSONObject3.optLong("claimed"))), 11.0f, -3159884, false);
                text6.setPadding(0, px(3.0f), 0, 0);
                linearLayout2.addView(text6);
            }
        }
        panel.addView(scroll(linearLayout2));
        linearLayout.addView(panel, new LinearLayout.LayoutParams(0, -1, 1.0f));
        FrameLayout panel3 = panel();
        LinearLayout linearLayout6 = new LinearLayout(this.ctx);
        linearLayout6.setOrientation(1);
        addPrizeStatus(linearLayout6);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams4.topMargin = px(12.0f);
        linearLayout6.addView(header("Призы недели по лигам", null), layoutParams4);
        JSONObject optJSONObject4 = jSONObject.optJSONObject("table");
        JSONArray optJSONArray3 = optJSONObject4 == null ? null : optJSONObject4.optJSONArray("league");
        JSONArray optJSONArray4 = optJSONObject4 == null ? null : optJSONObject4.optJSONArray("clan");
        TextView text7 = text("ЛИГИ У КОСТРА — ЛИЧНО, ЗА МЕСТА В ГРУППЕ", 10.0f, -1006284, true);
        text7.setLetterSpacing(0.12f);
        text7.setPadding(0, px(4.0f), 0, px(2.0f));
        linearLayout6.addView(text7);
        int i6 = 0;
        while (optJSONArray3 != null && i6 < optJSONArray3.length()) {
            JSONObject optJSONObject5 = optJSONArray3.optJSONObject(i6);
            JSONArray optJSONArray5 = optJSONObject5.optJSONArray("prizes");
            String optString2 = optJSONObject5.optString("name");
            String prizeList = (optJSONArray5 == null || optJSONArray5.length() == 0) ? "путь наверх: первые 7 мест — в лигу выше" : prizeList(optJSONArray5);
            JSONObject jSONObject2 = this.leagueData;
            linearLayout6.addView(prizeTableRow(optString2, prizeList, jSONObject2 != null && jSONObject2.optInt("tier") == i6));
            i6++;
        }
        TextView text8 = text("ЛИГА КЛАНОВ — В КАЗНУ КЛАНА, ЛИДЕР РАЗДАЁТ", 10.0f, -1006284, true);
        text8.setLetterSpacing(0.12f);
        text8.setPadding(0, px(8.0f), 0, px(2.0f));
        linearLayout6.addView(text8);
        for (int i7 = 0; optJSONArray4 != null && i7 < optJSONArray4.length(); i7++) {
            JSONObject optJSONObject6 = optJSONArray4.optJSONObject(i7);
            JSONArray optJSONArray6 = optJSONObject6.optJSONArray("prizes");
            linearLayout6.addView(prizeTableRow(optJSONObject6.optString("name"), (optJSONArray6 == null || optJSONArray6.length() == 0) ? "—" : prizeList(optJSONArray6), false));
        }
        JSONObject optJSONObject7 = jSONObject.optJSONObject("rules");
        if (optJSONObject7 != null) {
            linearLayout6.addView(header("Условия", null), layoutParams4);
            i = 0;
            TextView text9 = text("Лиги у костра: место — по опыту за неделю в любой из игр; приз получает тот, кто сыграл за неделю " + hoursMin(optJSONObject7.optLong("leagueMinPlay")) + " и чьему профилю " + optJSONObject7.optInt("profileDays") + " дней; в группе — от " + optJSONObject7.optInt("leagueMinActive") + " сталкеров с опытом. Не прошёл условия — приз уходит следующему.\nЛига кланов: от " + optJSONObject7.optInt("clanMinContrib") + " бойцов, приносивших очки, клану " + optJSONObject7.optInt("clanDays") + " дней, в группе — от " + optJSONObject7.optInt("clanMinActive") + " кланов с очками. Лидер раздаёт казну бойцам, которые в клане от " + optJSONObject7.optInt("payDays") + " дней и приносили очки, — вручную или по вкладу; одному — до " + ShopPage.fmt(optJSONObject7.optLong("payCap")) + " в неделю.\nПриз ждёт " + optJSONObject7.optInt("keepDays") + " дней. Один приз лиги в неделю на телефон. Профили с читами призов не получают.", 11.0f, -3159884, false);
            text9.setPadding(0, px(4.0f), 0, 0);
            linearLayout6.addView(text9);
        } else {
            i = 0;
        }
        panel3.addView(scroll(linearLayout6));
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(i, -1, 1.2f);
        layoutParams5.leftMargin = px(8.0f);
        linearLayout.addView(panel3, layoutParams5);
        setScreen(linearLayout);
    }

    /* renamed from: lambda$renderPrizes$180$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11195lambda$renderPrizes$180$rustalkertsSocialPage(String str, View view) {
        claimPrizes(str);
    }

    /* renamed from: lambda$renderPrizes$181$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11196lambda$renderPrizes$181$rustalkertsSocialPage(View view) {
        claimPrizes(null);
    }

    private View prizeTableRow(String str, String str2, boolean z) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(px(8.0f), px(3.0f), px(8.0f), px(3.0f));
        HubViews.Panel panel = new HubViews.Panel(this.ctx, z, 0, 0);
        if (z) {
            panel.tint(821077300);
        }
        linearLayout.setBackground(panel);
        linearLayout.addView(text(str, 12.0f, z ? -13702 : -1186094, true), new LinearLayout.LayoutParams(px(96.0f), -2));
        linearLayout.addView(text(str2, 11.5f, -13702, false), new LinearLayout.LayoutParams(0, -2, 1.0f));
        return linearLayout;
    }

    private void addPrizeStatus(LinearLayout linearLayout) {
        TextView text;
        String hoursMin;
        StringBuilder sb;
        linearLayout.addView(header("Ваш путь к призу", null));
        if (this.me == null) {
            linearLayout.addView(text("Создайте сталкера — и садитесь к костру", 12.0f, -7567756, false));
            return;
        }
        JSONObject jSONObject = this.leagueData;
        JSONObject optJSONObject = jSONObject != null ? jSONObject.optJSONObject("prizes") : null;
        if (optJSONObject == null) {
            linearLayout.addView(text(jSONObject == null ? "Сыграйте на этой неделе — и вы сядете к костру" : "Призы недели появятся с обновлением сервера", 12.0f, -7567756, false));
            return;
        }
        String optString = jSONObject.optString("tierName");
        JSONArray optJSONArray = optJSONObject.optJSONArray("list");
        JSONObject optJSONObject2 = optJSONObject.optJSONObject("me");
        if (optJSONObject2 == null) {
            optJSONObject2 = new JSONObject();
        }
        int leaguePlace = leaguePlace();
        String str = "";
        if (optJSONArray != null && optJSONArray.length() != 0) {
            if (leaguePlace > 0) {
                str = ", вы на " + leaguePlace + " месте";
            }
            text = text("Лига «" + optString + "»" + str + ". Призы за места: " + prizeList(optJSONArray), 12.0f, -1186094, true);
        } else {
            if (leaguePlace > 0) {
                str = ", " + leaguePlace + " место";
            }
            text = text("Вы в лиге «" + optString + "»" + str + ". Призы — с лиги Опытных: займите одно из первых " + jSONObject.optInt("up", TAB_COOP) + " мест группы — и на следующей неделе поборетесь за жетоны", 12.0f, -3159884, false);
        }
        text.setPadding(0, px(4.0f), 0, 0);
        linearLayout.addView(text);
        if (optJSONArray != null && optJSONArray.length() > 0) {
            if (optJSONObject2.optLong("tokens") > 0) {
                prizeCheck(linearLayout, true, "Вы на призовом месте: " + ShopPage.fmt(optJSONObject2.optLong("tokens")) + " " + tokensWord(optJSONObject2.optLong("tokens")) + " — удержите до понедельника");
            } else if (optJSONObject.optInt("active") < optJSONObject.optInt("minActive")) {
                prizeCheck(linearLayout, false, "В группе нужно " + optJSONObject.optInt("minActive") + " сталкеров с опытом — пока " + optJSONObject.optInt("active"));
            } else if (optJSONObject2.optLong("gap") > 0) {
                prizeCheck(linearLayout, false, "До призового места — " + ShopPage.fmt(optJSONObject2.optLong("gap")) + " опыта");
            }
        }
        long optLong = optJSONObject2.optLong("play");
        long optLong2 = optJSONObject2.optLong("needPlay", 7200L);
        boolean z = optLong >= optLong2;
        if (optLong >= optLong2) {
            hoursMin = hoursMin(optLong);
            sb = new StringBuilder("Сыграно за неделю ");
        } else {
            String hoursMin2 = hoursMin(optLong2);
            hoursMin = hoursMin(optLong2 - optLong);
            sb = new StringBuilder("Сыграть за неделю ");
            sb.append(hoursMin2);
            sb.append(" — ещё ");
        }
        sb.append(hoursMin);
        prizeCheck(linearLayout, z, sb.toString());
        prizeCheck(linearLayout, optJSONObject2.optBoolean("aged"), "Профилю " + optJSONObject2.optInt("needDays", TAB_COOP) + " дней");
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Моя группа", false);
        plate.textDp = 12.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda271
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10828lambda$addPrizeStatus$182$rustalkertsSocialPage(view);
            }
        });
        linearLayout2.addView(plate, new LinearLayout.LayoutParams(0, px(36.0f), 1.0f));
        final JSONObject optJSONObject3 = this.me.optJSONObject("clan");
        SocialViews.Plate plate2 = new SocialViews.Plate(this.ctx, optJSONObject3 != null ? "Казна клана" : "Найти клан", true);
        plate2.textDp = 12.0f;
        plate2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda272
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10830lambda$addPrizeStatus$184$rustalkertsSocialPage(optJSONObject3, view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, px(36.0f), 1.0f);
        layoutParams.leftMargin = px(6.0f);
        linearLayout2.addView(plate2, layoutParams);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.topMargin = px(8.0f);
        linearLayout.addView(linearLayout2, layoutParams2);
    }

    /* renamed from: lambda$addPrizeStatus$182$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10828lambda$addPrizeStatus$182$rustalkertsSocialPage(View view) {
        go(this.leagueScreen);
    }

    /* renamed from: lambda$addPrizeStatus$183$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10829lambda$addPrizeStatus$183$rustalkertsSocialPage(JSONObject jSONObject) {
        m11248lambda$warCard$420$rustalkertsSocialPage(jSONObject.optString("id"));
    }

    /* renamed from: lambda$addPrizeStatus$184$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10830lambda$addPrizeStatus$184$rustalkertsSocialPage(final JSONObject jSONObject, View view) {
        if (jSONObject != null) {
            go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda409
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m10829lambda$addPrizeStatus$183$rustalkertsSocialPage(jSONObject);
                }
            });
        } else {
            m11078lambda$new$0$rustalkertsSocialPage(4);
        }
    }

    private void addClanTokens(LinearLayout linearLayout, JSONObject jSONObject, final String str) {
        String str2;
        float f;
        final JSONObject optJSONObject = jSONObject.optJSONObject("tokens");
        if (optJSONObject == null) {
            return;
        }
        boolean z = (jSONObject.isNull("myRole") || jSONObject.optString("myRole", null) == null) ? false : true;
        long optLong = optJSONObject.optLong("tokens");
        if (z || optLong > 0) {
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.topMargin = px(10.0f);
            linearLayout.addView(header("Казна жетонов", ShopPage.fmt(optLong) + " " + tokensWord(optLong)), layoutParams);
            LinearLayout linearLayout2 = new LinearLayout(this.ctx);
            linearLayout2.setOrientation(1);
            linearLayout2.setBackground(new HubViews.Panel(this.ctx, false, -535094762, -401468912));
            linearLayout2.setPadding(px(10.0f), px(8.0f), px(10.0f), px(8.0f));
            LinearLayout linearLayout3 = new LinearLayout(this.ctx);
            linearLayout3.setOrientation(0);
            linearLayout3.setGravity(16);
            ImageView imageView = new ImageView(this.ctx);
            imageView.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_coins));
            linearLayout3.addView(imageView, new LinearLayout.LayoutParams(px(30.0f), px(30.0f)));
            TextView text = text(ShopPage.fmt(optLong), 22.0f, -13702, true);
            text.setShadowLayer(px(10.0f), 0.0f, 0.0f, -1997494988);
            linearLayout3.addView(text, lpLeft(TAB_CONTRACTS));
            if (z) {
                str2 = "Призы лиги кланов. Лидер раздаёт бойцам — вручную или по вкладу; бойцы забирают жетоны в «Призах недели»";
            } else {
                str2 = "Призы лиги кланов";
            }
            TextView text2 = text(str2, 11.0f, -3159884, false);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams2.leftMargin = px(10.0f);
            linearLayout3.addView(text2, layoutParams2);
            linearLayout2.addView(linearLayout3);
            if (optJSONObject.optBoolean("canShare") || optJSONObject.optBoolean("canPay")) {
                LinearLayout linearLayout4 = new LinearLayout(this.ctx);
                linearLayout4.setOrientation(0);
                SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Раздать по вкладу", true);
                plate.textDp = 12.0f;
                plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda472
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        SocialPage.this.m10820lambda$addClanTokens$185$rustalkertsSocialPage(str, optJSONObject, view);
                    }
                });
                linearLayout4.addView(plate, new LinearLayout.LayoutParams(0, px(38.0f), 1.0f));
                if (optJSONObject.optBoolean("canPay")) {
                    SocialViews.Plate plate2 = new SocialViews.Plate(this.ctx, "Выдать бойцу", false);
                    plate2.textDp = 12.0f;
                    plate2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda473
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            SocialPage.this.m10821lambda$addClanTokens$186$rustalkertsSocialPage(str, optJSONObject, view);
                        }
                    });
                    LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, px(38.0f), 1.0f);
                    layoutParams3.leftMargin = px(6.0f);
                    linearLayout4.addView(plate2, layoutParams3);
                }
                LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
                f = 8.0f;
                layoutParams4.topMargin = px(8.0f);
                linearLayout2.addView(linearLayout4, layoutParams4);
            } else {
                f = 8.0f;
            }
            JSONArray optJSONArray = optJSONObject.optJSONArray("log");
            int i = 0;
            while (optJSONArray != null && i < optJSONArray.length() && i < TAB_CONTRACTS) {
                JSONObject optJSONObject2 = optJSONArray.optJSONObject(i);
                TextView text3 = text(tokenLogLine(optJSONObject2), 11.0f, optJSONObject2.optLong("delta") > 0 ? -6299484 : -2304574, false);
                text3.setPadding(0, px(i == 0 ? f : 3.0f), 0, 0);
                linearLayout2.addView(text3);
                i++;
            }
            LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams5.topMargin = px(4.0f);
            linearLayout.addView(linearLayout2, layoutParams5);
        }
    }

    /* renamed from: lambda$addClanTokens$185$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10820lambda$addClanTokens$185$rustalkertsSocialPage(String str, JSONObject jSONObject, View view) {
        this.shareAmount = 0;
        shareDialog(str, jSONObject);
    }

    /* renamed from: lambda$addClanTokens$186$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10821lambda$addClanTokens$186$rustalkertsSocialPage(String str, JSONObject jSONObject, View view) {
        this.payTo = null;
        this.payAmount = 0;
        payDialog(str, jSONObject);
    }

    private static String tokenLogLine(JSONObject jSONObject) {
        String str;
        JSONObject optJSONObject;
        String optString;
        String optString2;
        long optLong = jSONObject.optLong("delta");
        String str2 = optLong > 0 ? "+" : "−";
        str = str2 + ShopPage.fmt(Math.abs(optLong)) + " · ";
        optJSONObject = jSONObject.optJSONObject("data");
        if (optJSONObject == null) {
            optJSONObject = new JSONObject();
        }
        optString = jSONObject.isNull("actor") ? "" : jSONObject.optString("actor");
        optString2 = jSONObject.isNull("target") ? "" : jSONObject.optString("target");
        String optString3 = jSONObject.optString("kind");
        optString3.hashCode();
        switch (optString3) {
            case "pay":
                return str + optString + " выдал «" + optString2 + "»";
            case "back":
                return str + "«" + optString2 + "» не забрал — вернулось в казну";
            case "prize":
                return str + "приз лиги «" + optJSONObject.optString("name") + "», " + optJSONObject.optInt("rank", 1) + " место";
            case "share":
                int optInt = optJSONObject.optInt("n");
                return str + optString + " раздал по вкладу " + optInt + " " + SocialViews.plural(optInt, "бойцу", "бойцам", "бойцам");
            default:
                return str + "казна";
        }
    }

    private void payDialog(final String str, final JSONObject jSONObject) {
        long j;
        JSONArray jSONArray;
        String str2;
        String str3;
        String str4;
        int i;
        int i2;
        long j2;
        JSONArray optJSONArray = jSONObject.optJSONArray("members");
        JSONObject optJSONObject = jSONObject.optJSONObject("rules");
        int optInt = optJSONObject != null ? optJSONObject.optInt("min", 5) : 5;
        int optInt2 = optJSONObject != null ? optJSONObject.optInt("cap", 500) : 500;
        int i3 = TAB_COOP;
        if (optJSONObject != null) {
            i3 = optJSONObject.optInt("days", TAB_COOP);
        }
        long optLong = jSONObject.optLong("tokens");
        LinearLayout dialogBox = dialogBox("Выдать бойцу", "Получает боец, который в клане от " + i3 + " дней и приносил очки; одному — до " + optInt2 + " в неделю. Себе — только «по вкладу», наравне со всеми.");
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        JSONObject jSONObject2 = this.me;
        final String str5 = "";
        String str6 = "id";
        String optString = jSONObject2 == null ? "" : jSONObject2.optString("id");
        int i4 = 0;
        int i5 = 0;
        while (optJSONArray != null && i4 < optJSONArray.length()) {
            JSONObject optJSONObject2 = optJSONArray.optJSONObject(i4);
            final String optString2 = optJSONObject2.optString(str6);
            if (optString2.equals(optString)) {
                jSONArray = optJSONArray;
                i2 = optInt;
                j2 = optLong;
                str2 = optString;
                str3 = str6;
                i = i4;
            } else {
                jSONArray = optJSONArray;
                boolean optBoolean = optJSONObject2.optBoolean("ok");
                boolean equals = optString2.equals(this.payTo);
                str2 = optString;
                str3 = str6;
                if (equals) {
                    int optInt3 = optJSONObject2.optInt("room");
                    str4 = optJSONObject2.optString("nick");
                    i5 = optInt3;
                } else {
                    str4 = str5;
                }
                i = i4;
                LinearLayout linearLayout2 = new LinearLayout(this.ctx);
                linearLayout2.setOrientation(0);
                linearLayout2.setGravity(16);
                int i6 = i5;
                i2 = optInt;
                j2 = optLong;
                linearLayout2.setPadding(px(8.0f), px(4.0f), px(8.0f), px(4.0f));
                HubViews.Panel panel = new HubViews.Panel(this.ctx, equals, 0, 0);
                if (equals) {
                    panel.tint(821077300);
                }
                linearLayout2.setBackground(panel);
                TextView text = text(optJSONObject2.optString("nick"), 12.5f, optBoolean ? -1186094 : -7567756, true);
                text.setSingleLine(true);
                text.setEllipsize(TextUtils.TruncateAt.END);
                linearLayout2.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
                linearLayout2.addView(text(optBoolean ? ShopPage.fmt(optJSONObject2.optLong("last") + optJSONObject2.optLong("points")) + " оч. · ещё " + optJSONObject2.optInt("room") : optJSONObject2.optString("why"), 10.5f, optBoolean ? -13702 : -7567756, false), lpLeft(TAB_CONTRACTS));
                if (optBoolean) {
                    linearLayout2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda380
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            SocialPage.this.m11082lambda$payDialog$187$rustalkertsSocialPage(optString2, str, jSONObject, view);
                        }
                    });
                    pressable(linearLayout2);
                }
                linearLayout.addView(linearLayout2);
                i5 = i6;
                str5 = str4;
            }
            i4 = i + 1;
            optJSONArray = jSONArray;
            optString = str2;
            str6 = str3;
            optInt = i2;
            optLong = j2;
        }
        int i7 = optInt;
        long j3 = optLong;
        if (linearLayout.getChildCount() == 0) {
            linearLayout.addView(text("В клане пока нет других бойцов", 12.0f, -7567756, false));
        }
        View scroll = scroll(linearLayout);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(150.0f));
        layoutParams.topMargin = px(6.0f);
        dialogBox.addView(scroll, layoutParams);
        long min = Math.min(j3, i5);
        if (this.payTo != null) {
            LinearLayout linearLayout3 = new LinearLayout(this.ctx);
            linearLayout3.setOrientation(0);
            int[] iArr = {10, 25, 50, 100, SIDE_W, 500};
            int i8 = 0;
            for (int i9 = TAB_CONTRACTS; i8 < i9; i9 = TAB_CONTRACTS) {
                final int i10 = iArr[i8];
                int i11 = i7;
                if (i10 >= i11) {
                    long j4 = i10;
                    if (j4 <= min) {
                        j = min;
                        linearLayout3.addView(chip(ShopPage.fmt(j4), i10 == this.payAmount, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda381
                            @Override // java.lang.Runnable
                            public final void run() {
                                SocialPage.this.m11083lambda$payDialog$188$rustalkertsSocialPage(i10, str, jSONObject);
                            }
                        }));
                        i8++;
                        i7 = i11;
                        min = j;
                    }
                }
                j = min;
                i8++;
                i7 = i11;
                min = j;
            }
            final long j5 = min;
            long j6 = i7;
            if (j5 >= j6 && j5 % 5 != 0 && j5 < 500) {
                linearLayout3.addView(chip(ShopPage.fmt(j5), j5 == ((long) this.payAmount), new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda382
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m11084lambda$payDialog$189$rustalkertsSocialPage(j5, str, jSONObject);
                    }
                }));
            }
            if (linearLayout3.getChildCount() == 0) {
                linearLayout3.addView(text(j3 < j6 ? "В казне не хватает жетонов" : "«" + str5 + "» больше не может получить на этой неделе", 11.5f, -7567756, false));
            }
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams2.topMargin = px(8.0f);
            dialogBox.addView(linearLayout3, layoutParams2);
        }
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(0);
        SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Отмена", false);
        plate.textDp = 13.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda383
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11085lambda$payDialog$190$rustalkertsSocialPage(view);
            }
        });
        linearLayout4.addView(plate, new LinearLayout.LayoutParams(0, px(44.0f), 1.0f));
        final String str7 = this.payTo;
        final int i12 = this.payAmount;
        SocialViews.Plate plate2 = new SocialViews.Plate(this.ctx, i12 > 0 ? "Выдать " + ShopPage.fmt(i12) : "Выберите сумму", i12 > 0);
        plate2.textDp = 13.0f;
        if (i12 <= 0) {
            plate2.setAlpha(0.55f);
        }
        plate2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda384
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11086lambda$payDialog$191$rustalkertsSocialPage(str7, i12, str5, view);
            }
        });
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, px(44.0f), 1.3f);
        layoutParams3.leftMargin = px(8.0f);
        linearLayout4.addView(plate2, layoutParams3);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams4.topMargin = px(12.0f);
        dialogBox.addView(linearLayout4, layoutParams4);
        showLayer(dialogBox);
    }

    /* renamed from: lambda$payDialog$187$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11082lambda$payDialog$187$rustalkertsSocialPage(String str, String str2, JSONObject jSONObject, View view) {
        this.payTo = str;
        this.payAmount = 0;
        payDialog(str2, jSONObject);
    }

    /* renamed from: lambda$payDialog$188$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11083lambda$payDialog$188$rustalkertsSocialPage(int i, String str, JSONObject jSONObject) {
        this.payAmount = i;
        payDialog(str, jSONObject);
    }

    /* renamed from: lambda$payDialog$189$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11084lambda$payDialog$189$rustalkertsSocialPage(long j, String str, JSONObject jSONObject) {
        this.payAmount = (int) j;
        payDialog(str, jSONObject);
    }

    /* renamed from: lambda$payDialog$190$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11085lambda$payDialog$190$rustalkertsSocialPage(View view) {
        closeLayer();
    }

    /* renamed from: lambda$payDialog$191$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11086lambda$payDialog$191$rustalkertsSocialPage(String str, int i, String str2, View view) {
        if (str == null || i <= 0) {
            toast(str == null ? "Выберите бойца" : "Выберите сумму", false);
            return;
        }
        long j = i;
        clanAction(SocialApi.body("action", "tokens_pay", "target", str, "tokens", Integer.valueOf(i)), "«" + str2 + "» получил " + ShopPage.fmt(j) + " " + tokensWord(j) + " — заберёт в «Призах недели»");
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v14, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r10v0, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r13v10 */
    /* JADX WARN: Type inference failed for: r13v8, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r13v9 */
    /* JADX WARN: Type inference failed for: r18v0 */
    /* JADX WARN: Type inference failed for: r18v1 */
    /* JADX WARN: Type inference failed for: r18v4 */
    /* JADX WARN: Type inference failed for: r23v0, types: [ru.stalker.ts.SocialPage] */
    private void shareDialog(String str, JSONObject jSONObject) {
        int i;
        float f;
        int i2;
        int i3;
        boolean z;
        int i4;
        int i5;
        ?? r13;
        JSONObject optJSONObject = jSONObject.optJSONObject("rules");
        int optInt = optJSONObject != null ? optJSONObject.optInt("min", 5) : 5;
        int optInt2 = optJSONObject != null ? optJSONObject.optInt("cap", 500) : 500;
        int i6 = TAB_COOP;
        if (optJSONObject != null) {
            i6 = optJSONObject.optInt("days", TAB_COOP);
        }
        long optLong = jSONObject.optLong("tokens");
        ?? dialogBox = dialogBox("Раздать по вкладу", "Казна делится по очкам, которые бойцы принесли клану за прошлую неделю. Кто в клане меньше " + i6 + " дней или не приносил очки — не получает; одному — до " + optInt2 + " в неделю.");
        final LinearLayout linearLayout = new LinearLayout(this.ctx);
        int i7 = 1;
        linearLayout.setOrientation(1);
        final SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Раздать", true);
        long j = (long) optInt;
        int i8 = (optLong > j ? 1 : (optLong == j ? 0 : -1));
        if (i8 < 0) {
            dialogBox.addView(text("В казне пока нет жетонов — они приходят призами лиги кланов", 12.0f, -7567756, false));
            f = 12.0f;
            r13 = 0;
            i = i8;
            i2 = -1;
        } else {
            LinearLayout linearLayout2 = new LinearLayout(this.ctx);
            linearLayout2.setOrientation(0);
            ?? r18 = 0;
            long max = Math.max(j, optLong / 4);
            long max2 = Math.max(j, optLong / 2);
            int i9 = 2;
            long[] jArr = {max, max2, optLong};
            String[] strArr = {"Четверть", "Половину", "Всё"};
            final ArrayList arrayList = new ArrayList();
            int i10 = 0;
            for (int i11 = 3; i10 < i11; i11 = 3) {
                final long j2 = jArr[i10];
                if (i10 >= i9 || (j2 < optLong && !(i10 == i7 && j2 == jArr[r18]))) {
                    i3 = i8;
                    final TextView chip = chip(strArr[i10] + " · " + ShopPage.fmt(j2), j2 == ((long) this.shareAmount) ? true : r18, null);
                    arrayList.add(chip);
                    z = r18;
                    i4 = 2;
                    i5 = i10;
                    chip.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda167
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            SocialPage.this.m11228lambda$shareDialog$192$rustalkertsSocialPage(j2, arrayList, chip, linearLayout, plate, view);
                        }
                    });
                    linearLayout2.addView(chip);
                } else {
                    i4 = i9;
                    i3 = i8;
                    z = r18;
                    i5 = i10;
                }
                i10 = i5 + 1;
                r18 = z;
                i9 = i4;
                i8 = i3;
                i7 = 1;
            }
            i = i8;
            boolean z2 = r18;
            f = 12.0f;
            i2 = -1;
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.topMargin = px(8.0f);
            dialogBox.addView(linearLayout2, layoutParams);
            ScrollView scroll = scroll(linearLayout);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, px(130.0f));
            layoutParams2.topMargin = px(6.0f);
            dialogBox.addView(scroll, layoutParams2);
            linearLayout.addView(text("Выберите сумму — покажу, кому сколько", 11.5f, -7567756, z2));
            r13 = z2;
        }
        ?? linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(r13);
        SocialViews.Plate plate2 = new SocialViews.Plate(this.ctx, i < 0 ? "Понятно" : "Отмена", r13);
        plate2.textDp = 13.0f;
        plate2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda168
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11229lambda$shareDialog$193$rustalkertsSocialPage(view);
            }
        });
        linearLayout3.addView(plate2, new LinearLayout.LayoutParams(r13, px(44.0f), 1.0f));
        if (i >= 0) {
            plate.textDp = 13.0f;
            plate.setAlpha(0.55f);
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda169
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11230lambda$shareDialog$194$rustalkertsSocialPage(view);
                }
            });
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(r13, px(44.0f), 1.3f);
            layoutParams3.leftMargin = px(8.0f);
            linearLayout3.addView(plate, layoutParams3);
        }
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(i2, -2);
        layoutParams4.topMargin = px(f);
        dialogBox.addView(linearLayout3, layoutParams4);
        showLayer(dialogBox);
    }

    /* renamed from: lambda$shareDialog$192$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11228lambda$shareDialog$192$rustalkertsSocialPage(long j, ArrayList arrayList, TextView textView, LinearLayout linearLayout, SocialViews.Plate plate, View view) {
        int i = (int) j;
        this.shareAmount = i;
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            TextView textView2 = (TextView) it.next();
            restyleChip(textView2, textView2 == textView);
        }
        previewShare(linearLayout, plate, i);
    }

    /* renamed from: lambda$shareDialog$193$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11229lambda$shareDialog$193$rustalkertsSocialPage(View view) {
        closeLayer();
    }

    /* renamed from: lambda$shareDialog$194$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11230lambda$shareDialog$194$rustalkertsSocialPage(View view) {
        int i = this.shareAmount;
        if (i <= 0) {
            toast("Выберите сумму", false);
        } else {
            clanAction(SocialApi.body("action", "tokens_share", "tokens", Integer.valueOf(i)), "Казна роздана — бойцы заберут жетоны в «Призах недели»");
        }
    }

    private void previewShare(final LinearLayout linearLayout, final SocialViews.Plate plate, final int i) {
        linearLayout.removeAllViews();
        linearLayout.addView(text("Считаю доли…", 11.5f, -7567756, false));
        this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda194
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11112lambda$previewShare$196$rustalkertsSocialPage(i, linearLayout, plate);
            }
        });
    }

    /* renamed from: lambda$previewShare$196$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11112lambda$previewShare$196$rustalkertsSocialPage(final int i, final LinearLayout linearLayout, final SocialViews.Plate plate) {
        ShopApi.Reply reply;
        try {
            reply = SocialApi.post("clan", SocialApi.body("action", "tokens_share", "tokens", Integer.valueOf(i), "dry", true));
        } catch (Exception unused) {
            reply = null;
        }
        final ShopApi.Reply reply2 = reply;
        this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda436
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11111lambda$previewShare$195$rustalkertsSocialPage(i, linearLayout, reply2, plate);
            }
        });
    }

    /* renamed from: lambda$previewShare$195$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11111lambda$previewShare$195$rustalkertsSocialPage(int i, LinearLayout linearLayout, ShopApi.Reply reply, SocialViews.Plate plate) {
        if (this.shareAmount != i) {
            return;
        }
        linearLayout.removeAllViews();
        if (reply == null || !reply.ok()) {
            linearLayout.addView(text(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), 11.5f, -19290, false));
            return;
        }
        JSONArray optJSONArray = reply.body.optJSONArray("paid");
        long j = 0;
        for (int i2 = 0; optJSONArray != null && i2 < optJSONArray.length(); i2++) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i2);
            j += optJSONObject.optLong("tokens");
            LinearLayout linearLayout2 = new LinearLayout(this.ctx);
            linearLayout2.setOrientation(0);
            TextView text = text(optJSONObject.optString("nick"), 12.0f, -1186094, false);
            text.setSingleLine(true);
            text.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout2.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
            linearLayout2.addView(prizeTag(optJSONObject.optLong("tokens")));
            linearLayout.addView(linearLayout2);
        }
        if (optJSONArray == null || optJSONArray.length() == 0) {
            linearLayout.addView(text("Некому раздать: нет бойцов, прошедших условия", 11.5f, -7567756, false));
            return;
        }
        plate.setText("Раздать " + ShopPage.fmt(j));
        plate.setAlpha(1.0f);
    }

    private Drawable glyph(int i, int i2, int i3) {
        BitmapDrawable bitmapDrawable = new BitmapDrawable(this.ctx.getResources(), SocialArt.bmp(this.ctx, i));
        float f = i3;
        bitmapDrawable.setBounds(0, 0, px(f), px(f));
        bitmapDrawable.setColorFilter(new PorterDuffColorFilter(i2, PorterDuff.Mode.SRC_IN));
        return bitmapDrawable;
    }

    private void loadFactions() {
        String str;
        JSONObject jSONObject = this.me;
        if (jSONObject != null) {
            str = "?me=" + jSONObject.optString("id");
        } else {
            str = "";
        }
        final String str2 = "factions" + str;
        this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda465
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11039lambda$loadFactions$198$rustalkertsSocialPage(str2);
            }
        });
    }

    /* renamed from: lambda$loadFactions$198$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11039lambda$loadFactions$198$rustalkertsSocialPage(String str) {
        final ShopApi.Reply reply;
        try {
            reply = SocialApi.get(str);
        } catch (Exception unused) {
            reply = null;
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda401
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11038lambda$loadFactions$197$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$loadFactions$197$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11038lambda$loadFactions$197$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            if (this.current == this.warScreen && this.facData == null) {
                setError(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), new SocialPage$$ExternalSyntheticLambda328(this));
                return;
            }
            return;
        }
        this.facData = reply.body;
        this.facAt = System.currentTimeMillis();
        HubViews.HubMap hubMap = this.hubMap;
        if (hubMap != null) {
            hubMap.setOwners(this.facData.optJSONArray("sectors"));
        }
        if (this.current == this.warScreen) {
            renderWar();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildWar() {
        this.tab = 0;
        if (this.facData == null) {
            setLoading("Связываюсь со штабом…");
        } else {
            renderWar();
        }
        loadFactions();
        if (this.zone == null) {
            loadZone(true);
        }
    }

    private static String facName(String str) {
        return SocialArt.FACTION_NAMES[SocialArt.factionIdx(str)];
    }

    private static int facColor(String str) {
        return SocialArt.FACTION_COLORS[SocialArt.factionIdx(str)];
    }

    private void renderWar() {
        JSONObject jSONObject = this.facData;
        float f = this.ctx.getResources().getDisplayMetrics().widthPixels;
        int min = Math.min(px(280.0f), (int) (0.29f * f));
        int min2 = Math.min(px(250.0f), (int) (f * 0.27f));
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        List<JSONObject> arrayList = new ArrayList<>();
        JSONObject jSONObject2 = this.zone;
        JSONArray optJSONArray = jSONObject2 == null ? null : jSONObject2.optJSONArray("list");
        if (optJSONArray != null) {
            for (int i = 0; i < optJSONArray.length(); i++) {
                arrayList.add(optJSONArray.optJSONObject(i));
            }
        }
        if (this.warMap == null) {
            this.warMap = new HubViews.HubMap(this.ctx);
        }
        if (this.warMap.getParent() != null) {
            ((ViewGroup) this.warMap.getParent()).removeView(this.warMap);
        }
        this.warMap.insetL = min;
        this.warMap.insetR = min2;
        this.warMap.setPeople(arrayList);
        String str = "sectors";
        this.warMap.setOwners(jSONObject.optJSONArray("sectors"));
        this.warMap.selected = this.warSel;
        this.warMap.listener = new HubViews.HubMap.Listener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda33
            @Override // ru.stalker.ts.HubViews.HubMap.Listener
            public final void onLevel(String str2, String str3) {
                SocialPage.this.m11213lambda$renderWar$199$rustalkertsSocialPage(str2, str3);
            }
        };
        frameLayout.addView(this.warMap, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(new HubViews.Panel(this.ctx, false));
        linearLayout.setPadding(px(10.0f), px(8.0f), px(10.0f), px(6.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_tg_war));
        imageView.setColorFilter(-1006284);
        linearLayout2.addView(imageView, new LinearLayout.LayoutParams(px(18.0f), px(18.0f)));
        TextView text = text("ВОЙНА ГРУППИРОВОК", 13.0f, -1006284, true);
        text.setLetterSpacing(0.14f);
        linearLayout2.addView(text, lpLeft(TAB_COOP));
        linearLayout.addView(linearLayout2);
        JSONObject optJSONObject = jSONObject.optJSONObject("week");
        linearLayout.addView(text("Итоги недели через " + until(Math.max(60L, optJSONObject == null ? 0L : (optJSONObject.optLong("end") - System.currentTimeMillis()) / 1000)), 10.5f, -6515068, false));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        JSONArray optJSONArray2 = jSONObject.optJSONArray("factions");
        long j = 1;
        if (optJSONArray2 != null) {
            int i2 = 0;
            while (i2 < optJSONArray2.length()) {
                j = Math.max(j, optJSONArray2.optJSONObject(i2).optLong("influence"));
                i2++;
                str = str;
            }
        }
        String str2 = str;
        JSONObject jSONObject3 = this.me;
        Object optString = jSONObject3 == null ? null : jSONObject3.optString("faction", "loner");
        if (optJSONArray2 != null) {
            int i3 = 0;
            while (i3 < optJSONArray2.length()) {
                JSONObject optJSONObject2 = optJSONArray2.optJSONObject(i3);
                String optString2 = optJSONObject2.optString("id");
                final int facColor = facColor(optString2);
                JSONArray jSONArray = optJSONArray2;
                int i4 = i3;
                LinearLayout linearLayout4 = new LinearLayout(this.ctx);
                linearLayout4.setOrientation(0);
                linearLayout4.setGravity(16);
                int i5 = min2;
                JSONObject jSONObject4 = jSONObject;
                FrameLayout frameLayout2 = frameLayout;
                List<JSONObject> list = arrayList;
                linearLayout4.setPadding(px(6.0f), px(5.0f), px(8.0f), px(5.0f));
                if (optString2.equals(optString)) {
                    linearLayout4.setBackground(new HubViews.Panel(this.ctx, false, -535094762, -401468912).tint((16777215 & facColor) | 570425344));
                }
                ImageView imageView2 = new ImageView(this.ctx);
                imageView2.setImageBitmap(SocialArt.patch(this.ctx, optString2));
                linearLayout4.addView(imageView2, new LinearLayout.LayoutParams(px(30.0f), px(34.0f)));
                LinearLayout linearLayout5 = new LinearLayout(this.ctx);
                linearLayout5.setOrientation(1);
                LinearLayout linearLayout6 = new LinearLayout(this.ctx);
                linearLayout6.setOrientation(0);
                linearLayout6.setGravity(16);
                int i6 = i4 + 1;
                int i7 = min;
                linearLayout6.addView(text(i6 + ". " + facName(optString2), 13.0f, facColor, true), new LinearLayout.LayoutParams(0, -2, 1.0f));
                linearLayout6.addView(text(ShopPage.fmt(optJSONObject2.optLong("influence")), 11.0f, -1186094, true));
                linearLayout5.addView(linearLayout6);
                final float optLong = ((float) optJSONObject2.optLong("influence")) / ((float) j);
                View view = new View(this.ctx) { // from class: ru.stalker.ts.SocialPage.17
                    final Paint p = new Paint(1);

                    @Override // android.view.View
                    protected void onDraw(Canvas canvas) {
                        float width = getWidth();
                        float height = getHeight();
                        this.p.setColor(654311423);
                        float f2 = height / 2.0f;
                        canvas.drawRoundRect(0.0f, 0.0f, width, height, f2, f2, this.p);
                        this.p.setColor(facColor);
                        float f3 = optLong;
                        if (f3 > 0.0f) {
                            canvas.drawRoundRect(0.0f, 0.0f, Math.max(height, width * f3), height, f2, f2, this.p);
                        }
                    }
                };
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(4.0f));
                layoutParams.topMargin = px(3.0f);
                linearLayout5.addView(view, layoutParams);
                int optInt = optJSONObject2.optInt(str2);
                int optInt2 = optJSONObject2.optInt("online");
                linearLayout5.addView(text(optInt + " " + SocialViews.plural(optInt, "сектор", "сектора", "секторов") + "  ·  " + optInt2 + " в эфире", 9.5f, -7567756, false));
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                layoutParams2.leftMargin = px(8.0f);
                linearLayout4.addView(linearLayout5, layoutParams2);
                LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams3.topMargin = px(3.0f);
                linearLayout3.addView(linearLayout4, layoutParams3);
                i3 = i6;
                optJSONArray2 = jSONArray;
                optString = optString;
                min2 = i5;
                jSONObject = jSONObject4;
                arrayList = list;
                frameLayout = frameLayout2;
                min = i7;
            }
        }
        JSONObject jSONObject5 = jSONObject;
        int i8 = min2;
        FrameLayout frameLayout3 = frameLayout;
        List<JSONObject> list2 = arrayList;
        ScrollView scroll = scroll(linearLayout3);
        scroll.setVerticalScrollBarEnabled(false);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams4.topMargin = px(6.0f);
        linearLayout.addView(scroll, layoutParams4);
        frameLayout3.addView(linearLayout, new FrameLayout.LayoutParams(min, -1, 8388611));
        frameLayout3.addView(this.warSel != null ? warSector(jSONObject5, list2) : warMine(jSONObject5), new FrameLayout.LayoutParams(i8, -1, 8388613));
        setScreen(frameLayout3);
    }

    /* renamed from: lambda$renderWar$199$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11213lambda$renderWar$199$rustalkertsSocialPage(String str, String str2) {
        String placeKey = HubViews.HubMap.placeKey(str, str2);
        if (placeKey != null && placeKey.equals(this.warSel)) {
            placeKey = null;
        }
        this.warSel = placeKey;
        renderWar();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r6v1 */
    /* JADX WARN: Type inference failed for: r6v2, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r6v6 */
    private View warMine(JSONObject jSONObject) {
        ?? r6;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(new HubViews.Panel(this.ctx, false));
        linearLayout.setPadding(px(12.0f), px(10.0f), px(12.0f), px(10.0f));
        JSONObject jSONObject2 = this.me;
        if (jSONObject2 == null) {
            TextView text = text("ВЫБЕРИТЕ СТОРОНУ", 13.0f, -13702, true);
            text.setLetterSpacing(0.12f);
            linearLayout.addView(text);
            TextView text2 = text("Создайте сталкера — его опыт на локациях станет очками вашей группировки", 11.5f, -2304574, false);
            text2.setPadding(0, px(4.0f), 0, px(10.0f));
            linearLayout.addView(text2);
            SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Создать", true);
            plate.textDp = 13.0f;
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda186
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11250lambda$warMine$200$rustalkertsSocialPage(view);
                }
            });
            linearLayout.addView(plate, new LinearLayout.LayoutParams(-1, px(40.0f)));
            return linearLayout;
        }
        String optString = jSONObject2.optString("faction", "loner");
        int facColor = facColor(optString);
        JSONObject optJSONObject = jSONObject.optJSONObject("me");
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageBitmap(SocialArt.patch(this.ctx, optString));
        linearLayout2.addView(imageView, new LinearLayout.LayoutParams(px(52.0f), px(60.0f)));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        TextView text3 = text("ВАША ГРУППИРОВКА", 9.5f, -6515068, true);
        text3.setLetterSpacing(0.14f);
        linearLayout3.addView(text3);
        linearLayout3.addView(text(facName(optString), 17.0f, facColor, true));
        linearLayout3.addView(text("Вклад за неделю: " + ShopPage.fmt(optJSONObject == null ? 0L : optJSONObject.optLong("points")), 10.5f, -1186094, false));
        linearLayout2.addView(linearLayout3, lpLeft(10));
        linearLayout.addView(linearLayout2);
        JSONArray optJSONArray = jSONObject.optJSONArray("orders");
        JSONObject jSONObject3 = null;
        if (optJSONArray != null) {
            for (int i = 0; i < optJSONArray.length(); i++) {
                if (optString.equals(optJSONArray.optJSONObject(i).optString("faction"))) {
                    jSONObject3 = optJSONArray.optJSONObject(i);
                }
            }
        }
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(1);
        linearLayout4.setBackground(new HubViews.Panel(this.ctx, true, -266069493, -183366394));
        linearLayout4.setPadding(px(10.0f), px(8.0f), px(10.0f), px(8.0f));
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        linearLayout5.setOrientation(0);
        linearLayout5.setGravity(16);
        ImageView imageView2 = new ImageView(this.ctx);
        imageView2.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_tg_order));
        imageView2.setColorFilter(-13702);
        linearLayout5.addView(imageView2, new LinearLayout.LayoutParams(px(16.0f), px(16.0f)));
        TextView text4 = text("ПРИКАЗ ШТАБА", 11.5f, -13702, true);
        text4.setLetterSpacing(0.16f);
        linearLayout5.addView(text4, lpLeft(TAB_CONTRACTS));
        linearLayout4.addView(linearLayout5);
        if (jSONObject3 != null) {
            linearLayout4.addView(text(jSONObject3.optString("title"), 14.0f, -1186094, true));
            linearLayout4.addView(text(gameName(jSONObject3.optString("game")) + " · " + SocialViews.SectionMap.nameOf(SocialViews.SectionMap.sectionOf(jSONObject3.optString("game"), jSONObject3.optString("level"))) + "  ·  очки ×" + String.format(SocialViews.RU, "%.1f", Double.valueOf(jSONObject3.optDouble("mult", 1.5d))) + " до " + HHMM.format(new Date(jSONObject3.optLong("endsAt"))), 10.5f, -2304574, false));
            final String placeKey = HubViews.HubMap.placeKey(jSONObject3.optString("game"), jSONObject3.optString("level"));
            linearLayout4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda187
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11251lambda$warMine$201$rustalkertsSocialPage(placeKey, view);
                }
            });
            pressable(linearLayout4);
            r6 = 0;
        } else {
            r6 = 0;
            linearLayout4.addView(text("Штаб готовит приказ — загляните позже", 11.0f, -2304574, false));
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(10.0f);
        linearLayout.addView(linearLayout4, layoutParams);
        TextView text5 = text("Опыт, заработанный на локации, — очки вашей группировке. У кого больше очков за неделю, тот и держит сектор", 10.5f, -6515068, r6);
        text5.setPadding(r6, px(8.0f), r6, r6);
        linearLayout.addView(text5, new LinearLayout.LayoutParams(-1, r6, 1.0f));
        long optLong = (optJSONObject == null ? 0L : optJSONObject.optLong("changeAt")) - System.currentTimeMillis();
        SocialViews.Plate plate2 = new SocialViews.Plate(this.ctx, optLong > 0 ? "Сменить через " + until(optLong / 1000) : "Сменить группировку", false);
        plate2.textDp = 12.0f;
        plate2.setEnabled(optLong <= 0);
        plate2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda188
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11252lambda$warMine$202$rustalkertsSocialPage(view);
            }
        });
        linearLayout.addView(plate2, new LinearLayout.LayoutParams(-1, px(38.0f)));
        return linearLayout;
    }

    /* renamed from: lambda$warMine$200$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11250lambda$warMine$200$rustalkertsSocialPage(View view) {
        go(new SocialPage$$ExternalSyntheticLambda37(this));
    }

    /* renamed from: lambda$warMine$201$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11251lambda$warMine$201$rustalkertsSocialPage(String str, View view) {
        this.warSel = str;
        renderWar();
    }

    /* renamed from: lambda$warMine$202$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11252lambda$warMine$202$rustalkertsSocialPage(View view) {
        pickFaction();
    }

    private View warSector(JSONObject jSONObject, List<JSONObject> list) {
        final String str;
        final String str2;
        boolean z;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        int i = 0;
        linearLayout.setBackground(new HubViews.Panel(this.ctx, false));
        linearLayout.setPadding(px(12.0f), px(10.0f), px(12.0f), px(10.0f));
        HashMap hashMap = new HashMap();
        JSONArray optJSONArray = jSONObject.optJSONArray("sectors");
        String str3 = null;
        if (optJSONArray != null) {
            int i2 = 0;
            str = null;
            str2 = null;
            while (i2 < optJSONArray.length()) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i2);
                if (this.warSel.equals(HubViews.HubMap.placeKey(optJSONObject.optString("game"), optJSONObject.optString("level")))) {
                    if (str3 == null) {
                        str = optJSONObject.optString("game");
                        str2 = optJSONObject.optString("level");
                        str3 = SocialViews.SectionMap.nameOf(SocialViews.SectionMap.sectionOf(str, str2));
                    }
                    JSONArray optJSONArray2 = optJSONObject.optJSONArray("top");
                    if (optJSONArray2 != null) {
                        for (int i3 = i; i3 < optJSONArray2.length(); i3++) {
                            JSONObject optJSONObject2 = optJSONArray2.optJSONObject(i3);
                            hashMap.merge(optJSONObject2.optString("faction"), Long.valueOf(optJSONObject2.optLong("points")), new ru.stalker.anomaly.SocialPage$$ExternalSyntheticLambda486());
                        }
                    }
                }
                i2++;
                i = 0;
            }
        } else {
            str = null;
            str2 = null;
        }
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        TextView text = text(str3 == null ? "СЕКТОР" : str3.toUpperCase(SocialViews.RU), 16.0f, -1186094, true);
        text.setLetterSpacing(0.08f);
        linearLayout2.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView text2 = text("✕", 16.0f, -7567756, true);
        text2.setPadding(px(8.0f), 0, 0, 0);
        text2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda111
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11253lambda$warSector$203$rustalkertsSocialPage(view);
            }
        });
        linearLayout2.addView(text2);
        linearLayout.addView(linearLayout2);
        ArrayList arrayList = new ArrayList(hashMap.entrySet());
        arrayList.sort(new Comparator() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda112
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                int compare;
                compare = Long.compare(((Long) ((Map.Entry) obj2).getValue()).longValue(), ((Long) ((Map.Entry) obj).getValue()).longValue());
                return compare;
            }
        });
        if (arrayList.isEmpty()) {
            linearLayout.addView(text("Ничья земля: за неделю здесь ещё никто не набрал очков. Сыграйте на этой локации — и сектор станет вашим", 11.0f, -2304574, false));
            z = true;
        } else {
            String str4 = (String) ((Map.Entry) arrayList.get(0)).getKey();
            LinearLayout linearLayout3 = new LinearLayout(this.ctx);
            linearLayout3.setOrientation(0);
            linearLayout3.setGravity(16);
            ImageView imageView = new ImageView(this.ctx);
            imageView.setImageBitmap(SocialArt.patch(this.ctx, str4));
            linearLayout3.addView(imageView, new LinearLayout.LayoutParams(px(34.0f), px(40.0f)));
            LinearLayout linearLayout4 = new LinearLayout(this.ctx);
            z = true;
            linearLayout4.setOrientation(1);
            linearLayout4.addView(text("ДЕРЖИТ СЕКТОР", 9.5f, -6515068, true));
            linearLayout4.addView(text(facName(str4), 15.0f, facColor(str4), true));
            linearLayout3.addView(linearLayout4, lpLeft(8));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.topMargin = px(6.0f);
            linearLayout.addView(linearLayout3, layoutParams);
            long max = Math.max(1L, ((Long) ((Map.Entry) arrayList.get(0)).getValue()).longValue());
            for (int i4 = 0; i4 < Math.min(5, arrayList.size()); i4++) {
                Map.Entry entry = (Map.Entry) arrayList.get(i4);
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, px(22.0f));
                layoutParams2.topMargin = px(5.0f);
                linearLayout.addView(new SocialViews.InfluenceBar(this.ctx, facName((String) entry.getKey()), ((Long) entry.getValue()).longValue(), max, facColor((String) entry.getKey()), this.me != null && ((String) entry.getKey()).equals(this.me.optString("faction"))), layoutParams2);
            }
        }
        Iterator<JSONObject> it = list.iterator();
        int i5 = 0;
        while (it.hasNext()) {
            JSONObject optJSONObject3 = it.next().optJSONObject("online");
            if (optJSONObject3 != null && "game".equals(optJSONObject3.optString("state")) && this.warSel.equals(HubViews.HubMap.placeKey(optJSONObject3.optString("game"), optJSONObject3.optString("level")))) {
                i5++;
            }
        }
        String str5 = i5 > 0 ? "● " + i5 + " " + SocialViews.plural(i5, "сталкер", "сталкера", "сталкеров") + " сейчас здесь" : "Сейчас здесь никого";
        int i6 = i5 > 0 ? -8397946 : -7567756;
        if (i5 <= 0) {
            z = false;
        }
        TextView text3 = text(str5, 11.0f, i6, z);
        text3.setPadding(0, px(8.0f), 0, 0);
        linearLayout.addView(text3, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        if (str != null) {
            SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Карточка локации", false);
            plate.textDp = 12.0f;
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda113
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11254lambda$warSector$205$rustalkertsSocialPage(str, str2, view);
                }
            });
            linearLayout.addView(plate, new LinearLayout.LayoutParams(-1, px(38.0f)));
        }
        return linearLayout;
    }

    /* renamed from: lambda$warSector$203$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11253lambda$warSector$203$rustalkertsSocialPage(View view) {
        this.warSel = null;
        renderWar();
    }

    /* renamed from: lambda$warSector$205$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11254lambda$warSector$205$rustalkertsSocialPage(String str, String str2, View view) {
        this.zoneMapGame = str;
        this.zoneLevel = SocialViews.SectionMap.sectionOf(str, str2);
        go(this.zoneScreen);
    }

    private void pickFaction() {
        if (this.me == null) {
            return;
        }
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(new HubViews.Panel(this.ctx, false));
        linearLayout.setPadding(px(14.0f), px(12.0f), px(14.0f), px(12.0f));
        TextView text = text("НА ЧЬЕЙ ВЫ СТОРОНЕ?", 14.0f, -13702, true);
        text.setLetterSpacing(0.12f);
        linearLayout.addView(text);
        linearLayout.addView(text("Сменить группировку можно раз в неделю. Уже набранные очки останутся прежней", 10.5f, -6515068, false));
        SocialViews.Grid grid = new SocialViews.Grid(this.ctx, 110, px(70.0f));
        grid.gap = px(5.0f);
        final String optString = this.me.optString("faction", "loner");
        for (int i = 0; i < SocialArt.FACTIONS.length; i++) {
            final String str = SocialArt.FACTIONS[i];
            LinearLayout linearLayout2 = new LinearLayout(this.ctx);
            linearLayout2.setOrientation(1);
            linearLayout2.setGravity(17);
            linearLayout2.setBackground(new HubViews.Panel(this.ctx, str.equals(optString), -535094762, -401468912));
            ImageView imageView = new ImageView(this.ctx);
            imageView.setImageBitmap(SocialArt.patch(this.ctx, str));
            linearLayout2.addView(imageView, new LinearLayout.LayoutParams(px(34.0f), px(38.0f)));
            linearLayout2.addView(text(SocialArt.FACTION_NAMES[i], 11.0f, SocialArt.FACTION_COLORS[i], true));
            linearLayout2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda117
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11105lambda$pickFaction$207$rustalkertsSocialPage(str, optString, view);
                }
            });
            pressable(linearLayout2);
            grid.addView(linearLayout2);
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(8.0f);
        linearLayout.addView(grid, layoutParams);
        showLayer(linearLayout);
    }

    /* renamed from: lambda$pickFaction$207$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11105lambda$pickFaction$207$rustalkertsSocialPage(final String str, String str2, View view) {
        if (str.equals(str2)) {
            closeLayer();
        } else {
            call(true, "me", SocialApi.body("nick", this.me.optString("nick"), "bio", this.me.optString("bio"), "faction", str, "portrait", Integer.valueOf(this.me.optInt("portrait", 1)), "w", ShopApi.wallet(this.ctx)), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda369
                @Override // ru.stalker.ts.SocialPage.Reply
                public final void done(ShopApi.Reply reply) {
                    SocialPage.this.m11104lambda$pickFaction$206$rustalkertsSocialPage(str, reply);
                }
            });
        }
    }

    /* renamed from: lambda$pickFaction$206$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11104lambda$pickFaction$206$rustalkertsSocialPage(String str, ShopApi.Reply reply) {
        if (reply == null) {
            toast("Нет связи с сервером", false);
            return;
        }
        if (!reply.ok()) {
            toast(SocialApi.error(reply), false);
            return;
        }
        this.me = reply.body.optJSONObject("profile");
        closeLayer();
        toast("Теперь вы — " + facName(str), true);
        loadFactions();
    }

    private static String emissionChip(JSONObject jSONObject) {
        long currentTimeMillis;
        if (jSONObject == null) {
            return null;
        }
        currentTimeMillis = System.currentTimeMillis();
        String optString = jSONObject.optString("state");
        optString.hashCode();
        switch (optString) {
            case "active":
                break;
            case "soon":
                long optLong = (jSONObject.optLong("startsAt") - currentTimeMillis) / 1000;
                if (optLong <= 259200) {
                    break;
                }
                break;
            case "after":
                if (jSONObject.optBoolean("done")) {
                }
                break;
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String emClockText(JSONObject jSONObject) {
        String str;
        long optLong = jSONObject.optLong("active".equals(jSONObject.optString("state")) ? "endsAt" : "startsAt") - System.currentTimeMillis();
        if (optLong < 0) {
            optLong = 0;
        }
        long j = optLong / 1000;
        if (j >= 86400) {
            str = (j / 86400) + " д  ";
        } else {
            str = "";
        }
        return str + String.format(SocialViews.RU, "%02d:%02d:%02d", Long.valueOf((j % 86400) / 3600), Long.valueOf((j % 3600) / 60), Long.valueOf(j % 60));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildEmission() {
        this.tab = 0;
        JSONObject jSONObject = this.zone;
        JSONObject optJSONObject = jSONObject == null ? null : jSONObject.optJSONObject("emission");
        if (optJSONObject != null) {
            this.emData = optJSONObject;
            renderEmission();
        } else {
            setLoading("Слушаю сводку учёных…");
        }
        call(false, "emission", null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda425
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10879lambda$buildEmission$208$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$buildEmission$208$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10879lambda$buildEmission$208$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply != null && reply.ok()) {
            this.emData = reply.body;
            renderEmission();
        } else if (this.emData == null) {
            setError(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), new SocialPage$$ExternalSyntheticLambda110(this));
        }
    }

    private void renderEmission() {
        String str;
        JSONObject jSONObject = this.emData;
        String optString = jSONObject.optString("state");
        boolean equals = "active".equals(optString);
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setBackground(new HubViews.Panel(this.ctx, false));
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_emission_bg));
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        layoutParams.setMargins(px(1.0f), px(1.0f), px(1.0f), px(1.0f));
        frameLayout.addView(imageView, layoutParams);
        View view = new View(this.ctx);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-234355965, -1341652221, 525059}));
        frameLayout.addView(view, layoutParams);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(16);
        linearLayout.setPadding(px(26.0f), px(12.0f), px(12.0f), px(12.0f));
        TextView text = text("СОБЫТИЕ ЗОНЫ  ·  КАЖДУЮ СУББОТУ В 20:00 ПО МОСКВЕ", 9.5f, -34208, true);
        text.setLetterSpacing(0.18f);
        linearLayout.addView(text);
        TextView text2 = text("ВЫБРОС", 36.0f, -1186094, true);
        text2.setLetterSpacing(0.14f);
        text2.setShadowLayer(px(10.0f), 0.0f, 0.0f, -5236728);
        linearLayout.addView(text2);
        if (equals) {
            str = "Идёт прямо сейчас! До конца:";
        } else if ("after".equals(optString)) {
            str = jSONObject.optBoolean("done") ? "Зона выстояла — медаль «Пережил Выброс» у всех, кто был в игре" : "Цель не взята. Следующий Выброс — в субботу";
        } else {
            str = "До начала:";
        }
        linearLayout.addView(text(str, 12.0f, -2304574, false));
        if (!"after".equals(optString)) {
            TextView text3 = text(emClockText(jSONObject), 26.0f, equals ? -38320 : -1186094, true);
            this.emClock = text3;
            text3.setLetterSpacing(0.06f);
            linearLayout.addView(this.emClock);
            this.ui.removeCallbacks(this.emTick);
            this.ui.postDelayed(this.emTick, 1000L);
        }
        long max = Math.max(1L, jSONObject.optLong("goal", 100000L));
        long min = Math.min(max, jSONObject.optLong("progress"));
        TextView text4 = text("ВСЕ ВМЕСТЕ: " + ShopPage.fmt(min) + " / " + ShopPage.fmt(max) + " МУТАНТОВ", 11.0f, -20320, true);
        text4.setLetterSpacing(0.1f);
        text4.setPadding(0, px(10.0f), 0, px(4.0f));
        linearLayout.addView(text4);
        final float f = ((float) min) / ((float) max);
        linearLayout.addView(new View(this.ctx) { // from class: ru.stalker.ts.SocialPage.19
            final Paint p = new Paint(1);

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                float width = getWidth();
                float height = getHeight();
                this.p.setShader(null);
                this.p.setColor(1090519039);
                float f2 = height / 2.0f;
                canvas.drawRoundRect(0.0f, 0.0f, width, height, f2, f2, this.p);
                this.p.setShader(new LinearGradient(0.0f, 0.0f, width, 0.0f, -7728634, -38336, Shader.TileMode.CLAMP));
                float f3 = f;
                if (f3 > 0.0f) {
                    canvas.drawRoundRect(0.0f, 0.0f, Math.max(height, width * f3), height, f2, f2, this.p);
                }
            }
        }, new LinearLayout.LayoutParams(-1, px(8.0f)));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.addView(emBadge("×" + jSONObject.optInt("mult", 2) + " ОПЫТА ВО ВСЕХ ИГРАХ"));
        linearLayout2.addView(emBadge("МЕДАЛЬ «ПЕРЕЖИЛ ВЫБРОС»"), lpLeft(TAB_CONTRACTS));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams2.topMargin = px(10.0f);
        linearLayout.addView(linearLayout2, layoutParams2);
        TextView text5 = text("На время Выброса опыт в любой из четырёх игр удваивается, а каждый убитый мутант идёт в общую цель. Возьмём её — медаль получат все, кто был в игре", 10.5f, -6515068, false);
        text5.setPadding(0, px(8.0f), 0, 0);
        linearLayout.addView(text5);
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(Math.min(px(460.0f), (int) (this.ctx.getResources().getDisplayMetrics().widthPixels * 0.55f)), -1, 8388611));
        setScreen(frameLayout);
    }

    private TextView emBadge(String str) {
        TextView text = text(str, 9.5f, -7976, true);
        text.setLetterSpacing(0.1f);
        text.setPadding(px(9.0f), px(4.0f), px(9.0f), px(4.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-1066397688);
        gradientDrawable.setStroke(Math.max(1, px(1.0f)), -1426104256);
        gradientDrawable.setCornerRadius(px(4.0f));
        text.setBackground(gradientDrawable);
        return text;
    }

    private List<Object[]> zoneClans() {
        ArrayList arrayList = new ArrayList();
        JSONObject jSONObject = this.terrData;
        JSONArray optJSONArray = jSONObject == null ? null : jSONObject.optJSONArray("list");
        if (optJSONArray != null) {
            for (int i = 0; i < optJSONArray.length(); i++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                JSONObject optJSONObject2 = optJSONObject == null ? null : optJSONObject.optJSONObject("owner");
                if (optJSONObject2 != null) {
                    arrayList.add(new Object[]{optJSONObject.optString("game"), optJSONObject.optString("level"), Integer.valueOf(SocialArt.clanColor(optJSONObject2.optInt("color"))), optJSONObject2.optString("tag"), Boolean.valueOf(contested(optJSONObject))});
                }
            }
        }
        return arrayList;
    }

    private static boolean contested(JSONObject jSONObject) {
        JSONObject optJSONObject = jSONObject.optJSONObject("owner");
        JSONObject optJSONObject2 = jSONObject.optJSONObject("leader");
        if (optJSONObject != null && optJSONObject2 != null && !optJSONObject2.optString("id").equals(optJSONObject.optString("id"))) {
            return true;
        }
        JSONArray optJSONArray = jSONObject.optJSONArray("top");
        if (optJSONArray != null && optJSONArray.length() >= 2) {
            long optLong = optJSONArray.optJSONObject(0).optLong("points");
            long optLong2 = optJSONArray.optJSONObject(1).optLong("points");
            if (optLong2 > 0 && optLong2 * 4 >= optLong * 3) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void renderZone() {
        int i;
        int i2;
        boolean z;
        String[][] strArr;
        String str;
        JSONObject territoryOf;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        int i3 = 0;
        linearLayout.setOrientation(0);
        JSONArray optJSONArray = this.zone.optJSONArray("list");
        List<JSONObject> arrayList = new ArrayList<>();
        if (optJSONArray != null) {
            for (int i4 = 0; i4 < optJSONArray.length(); i4++) {
                arrayList.add(optJSONArray.optJSONObject(i4));
            }
        }
        String str2 = this.zoneLevel;
        if (str2 != null && SocialViews.SectionMap.find(str2) == null) {
            this.zoneLevel = null;
        }
        this.zoneBySec.clear();
        HashMap hashMap = new HashMap();
        Iterator<JSONObject> it = arrayList.iterator();
        int i5 = 0;
        while (true) {
            i = 1;
            if (!it.hasNext()) {
                break;
            }
            JSONObject next = it.next();
            JSONObject optJSONObject = next.optJSONObject("online");
            if (optJSONObject != null && "game".equals(optJSONObject.optString("state"))) {
                String optString = optJSONObject.optString("game");
                i5++;
                hashMap.put(optString, Integer.valueOf((hashMap.containsKey(optString) ? ((Integer) hashMap.get(optString)).intValue() : 0) + 1));
                String sectionOf = SocialViews.SectionMap.sectionOf(optString, optJSONObject.optString("level", ""));
                if (sectionOf != null) {
                    if (!this.zoneBySec.containsKey(sectionOf)) {
                        this.zoneBySec.put(sectionOf, new ArrayList());
                    }
                    this.zoneBySec.get(sectionOf).add(next);
                }
            }
        }
        if (this.zoneMapGame == null && (str = this.zoneLevel) != null && !this.zoneBySec.containsKey(str) && ((territoryOf = territoryOf(this.zoneLevel)) == null || territoryOf.optJSONObject("owner") == null)) {
            this.zoneMapGame = SocialViews.SectionMap.find(this.zoneLevel).game;
        }
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        String[][] strArr2 = ZONE_GAMES;
        int length = strArr2.length;
        int i6 = 0;
        HashMap hashMap2 = hashMap;
        while (i6 < length) {
            String[] strArr3 = strArr2[i6];
            String str3 = strArr3[i3];
            int intValue = str3 == null ? i5 : hashMap2.containsKey(str3) ? ((Integer) hashMap2.get(strArr3[i3])).intValue() : i3;
            String str4 = strArr3[i3];
            if (str4 != null) {
                i2 = i3;
                z = str4.equals(this.zoneMapGame);
            } else if (this.zoneMapGame == null) {
                i2 = i3;
                z = i;
            } else {
                int i7 = i3;
                i2 = i7 == true ? 1 : 0;
                z = i7;
            }
            final String str5 = strArr3[i2];
            int i8 = i;
            HashMap hashMap3 = hashMap2;
            int i9 = i5;
            TextView chip = chip(strArr3[i8] + " · " + intValue, z, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda452
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11214lambda$renderZone$209$rustalkertsSocialPage(str5);
                }
            });
            if (strArr3[i2] == null || z != 0) {
                strArr = strArr2;
            } else {
                strArr = strArr2;
                SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder("● " + strArr3[i8] + " · " + intValue);
                int i10 = i2;
                spannableStringBuilder.setSpan(new ForegroundColorSpan(HubViews.gameColor(strArr3[i2])), i10, i8, i10);
                chip.setText(spannableStringBuilder);
            }
            linearLayout3.addView(chip);
            i6++;
            hashMap2 = hashMap3;
            i5 = i9;
            strArr2 = strArr;
            i3 = 0;
            i = 1;
        }
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.ctx);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        horizontalScrollView.addView(linearLayout3);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = px(6.0f);
        linearLayout2.addView(horizontalScrollView, layoutParams);
        final FrameLayout frameLayout = new FrameLayout(this.ctx);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-16053495);
        gradientDrawable.setStroke(Math.max(1, px(1.0f)), 1441834292);
        gradientDrawable.setCornerRadius(px(8.0f));
        frameLayout.setBackground(gradientDrawable);
        frameLayout.setPadding(px(1.0f), px(1.0f), px(1.0f), px(1.0f));
        frameLayout.setClipToOutline(true);
        if (this.zoneMap == null) {
            HubViews.HubMap hubMap = new HubViews.HubMap(this.ctx);
            this.zoneMap = hubMap;
            hubMap.clanFlagsAll = true;
        }
        final HubViews.HubMap hubMap2 = this.zoneMap;
        if (hubMap2.getParent() != null) {
            ((ViewGroup) hubMap2.getParent()).removeView(hubMap2);
        }
        hubMap2.insetR = 0.0f;
        hubMap2.insetL = 0.0f;
        hubMap2.keepBh = 0.0f;
        hubMap2.keepTRh = 0.0f;
        hubMap2.keepTRw = 0.0f;
        hubMap2.keepTLh = 0.0f;
        hubMap2.keepTLw = 0.0f;
        hubMap2.game = this.zoneMapGame;
        hubMap2.setPeople(arrayList);
        hubMap2.setClans(zoneClans());
        JSONObject optJSONObject2 = this.zone.optJSONObject("emission");
        hubMap2.emission = optJSONObject2 != null && "active".equals(optJSONObject2.optString("state"));
        final String keyOfSec = HubViews.HubMap.keyOfSec(this.zoneLevel);
        boolean z2 = (keyOfSec == null || keyOfSec.equals(hubMap2.selected)) ? false : true;
        hubMap2.selected = keyOfSec;
        if (z2) {
            hubMap2.focus(keyOfSec);
        }
        hubMap2.listener = new HubViews.HubMap.Listener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda453
            @Override // ru.stalker.ts.HubViews.HubMap.Listener
            public final void onLevel(String str6, String str7) {
                SocialPage.this.m11215lambda$renderZone$210$rustalkertsSocialPage(str6, str7);
            }
        };
        hubMap2.onEmptyTap = new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda454
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11216lambda$renderZone$211$rustalkertsSocialPage();
            }
        };
        hubMap2.onPan = null;
        frameLayout.addView(hubMap2, new FrameLayout.LayoutParams(-1, -1));
        if (this.zoneLevel == null) {
            TextView text = text("Коснитесь локации  ·  ● число в игре  ·  флаг — клан-хозяин  ·  красный знак — идёт борьба", 9.5f, -4607590, false);
            text.setSingleLine(true);
            text.setEllipsize(TextUtils.TruncateAt.END);
            text.setPadding(px(8.0f), px(3.0f), px(8.0f), px(4.0f));
            GradientDrawable gradientDrawable2 = new GradientDrawable();
            gradientDrawable2.setColor(-670430712);
            gradientDrawable2.setCornerRadius(px(6.0f));
            text.setBackground(gradientDrawable2);
            FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-2, -2, 8388691);
            layoutParams2.setMargins(px(6.0f), 0, px(6.0f), px(6.0f));
            frameLayout.addView(text, layoutParams2);
        }
        if (this.zoneLevel != null && keyOfSec != null && hubMap2.spotByKey(keyOfSec) != null) {
            List<JSONObject> arrayList2 = new ArrayList<>(hubMap2.spotByKey(keyOfSec).people);
            final LinearLayout linearLayout4 = new LinearLayout(this.ctx);
            linearLayout4.setOrientation(1);
            linearLayout4.setBackground(new HubViews.Panel(this.ctx, true, -199550442, -166916853));
            linearLayout4.setPadding(px(10.0f), px(8.0f), px(10.0f), px(9.0f));
            linearLayout4.setClickable(true);
            buildLocationCard(linearLayout4, this.zoneLevel, arrayList2, true);
            linearLayout4.setVisibility(4);
            if (keyOfSec.equals(this.zonePopKey)) {
                linearLayout4.setTranslationX(this.zonePopX);
                linearLayout4.setTranslationY(this.zonePopY);
                linearLayout4.setVisibility(0);
            }
            final int px = px(8.0f);
            FrameLayout.LayoutParams layoutParams3 = new FrameLayout.LayoutParams(px(290.0f), -2, 8388659);
            layoutParams3.setMargins(px, px, px, px);
            frameLayout.addView(linearLayout4, layoutParams3);
            final Runnable runnable = new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda455
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11217lambda$renderZone$212$rustalkertsSocialPage(hubMap2, keyOfSec, frameLayout, linearLayout4, px);
                }
            };
            linearLayout4.addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda456
                @Override // android.view.View.OnLayoutChangeListener
                public final void onLayoutChange(View view, int i11, int i12, int i13, int i14, int i15, int i16, int i17, int i18) {
                    runnable.run();
                }
            });
            hubMap2.onPan = runnable;
        }
        linearLayout2.addView(frameLayout, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -1, 1.45f));
        FrameLayout panel = panel();
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        linearLayout5.setOrientation(1);
        buildZoneLists(linearLayout5, arrayList);
        panel.addView(linearLayout5);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, -1, 1.0f);
        layoutParams4.leftMargin = px(6.0f);
        linearLayout.addView(panel, layoutParams4);
        if (this.content.getChildCount() >= 1) {
            FrameLayout frameLayout2 = this.content;
            if (frameLayout2.getChildAt(frameLayout2.getChildCount() - 1).getTag() == ZONE_TAG) {
                this.content.removeAllViews();
                this.content.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
                linearLayout.setTag(ZONE_TAG);
            }
        }
        setScreen(linearLayout);
        linearLayout.setTag(ZONE_TAG);
    }

    /* renamed from: lambda$renderZone$209$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11214lambda$renderZone$209$rustalkertsSocialPage(String str) {
        String str2 = this.zoneMapGame;
        if (str == null) {
            if (str2 == null) {
                return;
            }
        } else if (str.equals(str2)) {
            return;
        }
        this.zoneMapGame = str;
        String str3 = this.zoneLevel;
        SocialViews.SectionMap.Sec find = str3 == null ? null : SocialViews.SectionMap.find(str3);
        if (find != null && str != null && !str.equals(find.game)) {
            this.zoneLevel = null;
        }
        renderZone();
    }

    /* renamed from: lambda$renderZone$210$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11215lambda$renderZone$210$rustalkertsSocialPage(String str, String str2) {
        String key = SocialViews.SectionMap.key(str, str2);
        if (key.equals(this.zoneLevel)) {
            key = null;
        }
        this.zoneLevel = key;
        renderZone();
    }

    /* renamed from: lambda$renderZone$211$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11216lambda$renderZone$211$rustalkertsSocialPage() {
        if (this.zoneLevel == null) {
            return;
        }
        this.zoneLevel = null;
        renderZone();
    }

    /* renamed from: lambda$renderZone$212$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11217lambda$renderZone$212$rustalkertsSocialPage(HubViews.HubMap hubMap, String str, FrameLayout frameLayout, LinearLayout linearLayout, int i) {
        float[] screenOf = hubMap.screenOf(str);
        int width = frameLayout.getWidth();
        int height = frameLayout.getHeight();
        int width2 = linearLayout.getWidth();
        int height2 = linearLayout.getHeight();
        if (screenOf == null || width2 == 0 || width == 0) {
            return;
        }
        float f = screenOf[0];
        if (f >= 0.0f) {
            float f2 = width;
            if (f <= f2) {
                float px = px(30.0f);
                float f3 = screenOf[0];
                float f4 = f3 + px;
                float f5 = width2;
                if (f4 + f5 > width - i) {
                    f4 = (f3 - px) - f5;
                }
                float f6 = i;
                if (f4 < f6) {
                    f4 = f3 < f2 / 2.0f ? r4 - width2 : f6;
                }
                float max = Math.max(f6, Math.min((height - i) - height2, screenOf[1] - (height2 / 2.0f)));
                float f7 = f4 - f6;
                linearLayout.setTranslationX(f7);
                float f8 = max - f6;
                linearLayout.setTranslationY(f8);
                linearLayout.setVisibility(0);
                this.zonePopKey = str;
                this.zonePopX = f7;
                this.zonePopY = f8;
                return;
            }
        }
        linearLayout.setVisibility(4);
    }

    private View placeDot(final int i, final int i2, final int i3) {
        return new View(this.ctx) { // from class: ru.stalker.ts.SocialPage.20
            final Paint p = new Paint(1);
            final TextPaint tp = new TextPaint(1);

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                float width = getWidth() / 2.0f;
                float height = getHeight() / 2.0f;
                float min = Math.min(width, height) - SocialPage.this.px(4.0f);
                if (i3 != 0) {
                    this.p.setStyle(Paint.Style.STROKE);
                    this.p.setStrokeWidth(SocialPage.this.px(2.4f));
                    this.p.setColor(i3);
                    canvas.drawCircle(width, height, SocialPage.this.px(2.2f) + min, this.p);
                    this.p.setStyle(Paint.Style.FILL);
                }
                if (i > 0) {
                    this.p.setColor(i2);
                    canvas.drawCircle(width, height, min, this.p);
                    this.tp.setTypeface(SocialArt.COND);
                    this.tp.setTextSize(SocialPage.this.px(i > 99 ? 10.0f : 13.0f));
                    this.tp.setTextAlign(Paint.Align.CENTER);
                    this.tp.setColor(-16053495);
                    int i4 = i;
                    canvas.drawText(i4 > 99 ? "99+" : String.valueOf(i4), width, height - ((this.tp.descent() + this.tp.ascent()) / 2.0f), this.tp);
                    return;
                }
                this.p.setColor(-15066859);
                canvas.drawCircle(width, height, min, this.p);
                float px = SocialPage.this.px(4.0f);
                canvas.save();
                canvas.rotate(45.0f, width, height);
                Paint paint = this.p;
                int i5 = i3;
                if (i5 == 0) {
                    i5 = -1057970892;
                }
                paint.setColor(i5);
                canvas.drawRect(width - px, height - px, width + px, height + px, this.p);
                canvas.restore();
            }
        };
    }

    private void buildZoneLists(LinearLayout linearLayout, List<JSONObject> list) {
        linearLayout.addView(header("В эфире", String.valueOf(this.zone.optInt("online"))));
        ArrayList arrayList = new ArrayList();
        JSONObject jSONObject = this.me;
        String optString = (jSONObject == null || jSONObject.optJSONObject("clan") == null) ? null : this.me.optJSONObject("clan").optString("id");
        int i = 0;
        int i2 = 0;
        for (JSONObject jSONObject2 : list) {
            boolean optBoolean = jSONObject2.optBoolean("friend");
            boolean z = (optString == null || jSONObject2.optJSONObject("clan") == null || !optString.equals(jSONObject2.optJSONObject("clan").optString("id"))) ? false : true;
            if (optBoolean) {
                i++;
            }
            if (z) {
                i2++;
            }
            int i3 = this.zoneChip;
            if (i3 != 1 || optBoolean) {
                if (i3 != 2 || z) {
                    arrayList.add(jSONObject2);
                }
            }
        }
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.addView(chip("Эфир", this.zoneChip == 0, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda196
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10929lambda$buildZoneLists$214$rustalkertsSocialPage();
            }
        }));
        linearLayout2.addView(chip("Локации", this.zoneChip == 5, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda197
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10930lambda$buildZoneLists$215$rustalkertsSocialPage();
            }
        }));
        linearLayout2.addView(chip("Войны", this.zoneChip == 4, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda198
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10931lambda$buildZoneLists$216$rustalkertsSocialPage();
            }
        }));
        linearLayout2.addView(chip("Война кланов", false, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda199
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10932lambda$buildZoneLists$217$rustalkertsSocialPage();
            }
        }));
        if (this.me != null) {
            linearLayout2.addView(chip("Лента", this.zoneChip == 3, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda200
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m10933lambda$buildZoneLists$218$rustalkertsSocialPage();
                }
            }));
        }
        linearLayout2.addView(chip("Друзья " + i, this.zoneChip == 1, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda201
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10934lambda$buildZoneLists$219$rustalkertsSocialPage();
            }
        }));
        if (optString != null) {
            linearLayout2.addView(chip("Клан " + i2, this.zoneChip == 2, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda202
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m10935lambda$buildZoneLists$220$rustalkertsSocialPage();
                }
            }));
        }
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.ctx);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        horizontalScrollView.addView(linearLayout2);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(0, px(7.0f), 0, px(5.0f));
        linearLayout.addView(horizontalScrollView, layoutParams);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        if (this.me == null && this.meLoaded) {
            linearLayout3.addView(createBanner(), rowLp());
        }
        int i4 = this.zoneChip;
        if (i4 == 4) {
            buildWarsBoard(linearLayout3);
        } else if (i4 == 5) {
            buildLocationsList(linearLayout3);
        } else if (i4 == 3 && this.me != null) {
            JSONArray jSONArray = this.feedData;
            if (jSONArray == null) {
                linearLayout3.addView(empty("Ловлю эфир…"));
            } else if (jSONArray.length() == 0) {
                linearLayout3.addView(empty("Лента пуста. Здесь появятся события друзей и клана: контракты, звания, подарки, вступления в клан"));
            } else {
                for (int i5 = 0; i5 < this.feedData.length(); i5++) {
                    linearLayout3.addView(feedRow(this.feedData.optJSONObject(i5)), rowLp());
                }
            }
        } else {
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                linearLayout3.addView(personRow((JSONObject) it.next(), null, null), rowLp());
            }
            if (arrayList.isEmpty()) {
                TextView text = text(this.zoneChip == 1 ? "Друзей сейчас нет в эфире" : "В эфире тишина. Зайдите позже — или позовите друзей", 13.0f, -7567756, false);
                text.setGravity(17);
                text.setPadding(px(10.0f), px(24.0f), px(10.0f), px(10.0f));
                linearLayout3.addView(text);
            }
        }
        linearLayout.addView(scroll(linearLayout3), new LinearLayout.LayoutParams(-1, 0, 1.0f));
    }

    /* renamed from: lambda$buildZoneLists$214$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10929lambda$buildZoneLists$214$rustalkertsSocialPage() {
        this.zoneChip = 0;
        renderZone();
    }

    /* renamed from: lambda$buildZoneLists$215$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10930lambda$buildZoneLists$215$rustalkertsSocialPage() {
        this.zoneChip = 5;
        renderZone();
    }

    /* renamed from: lambda$buildZoneLists$216$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10931lambda$buildZoneLists$216$rustalkertsSocialPage() {
        this.zoneChip = 4;
        loadWars();
        renderZone();
    }

    /* renamed from: lambda$buildZoneLists$217$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10932lambda$buildZoneLists$217$rustalkertsSocialPage() {
        go(new SocialPage$$ExternalSyntheticLambda104(this));
    }

    /* renamed from: lambda$buildZoneLists$218$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10933lambda$buildZoneLists$218$rustalkertsSocialPage() {
        this.zoneChip = 3;
        loadFeed();
        renderZone();
    }

    /* renamed from: lambda$buildZoneLists$219$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10934lambda$buildZoneLists$219$rustalkertsSocialPage() {
        this.zoneChip = 1;
        renderZone();
    }

    /* renamed from: lambda$buildZoneLists$220$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10935lambda$buildZoneLists$220$rustalkertsSocialPage() {
        this.zoneChip = 2;
        renderZone();
    }

    private JSONObject territoryOf(String str) {
        JSONObject jSONObject = this.terrData;
        JSONArray optJSONArray = jSONObject == null ? null : jSONObject.optJSONArray("list");
        if (optJSONArray != null) {
            for (int i = 0; i < optJSONArray.length(); i++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                if (str.equals(SocialViews.SectionMap.key(optJSONObject.optString("game"), optJSONObject.optString("level")))) {
                    return optJSONObject;
                }
            }
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void buildLocationsList(LinearLayout linearLayout) {
        ArrayList<SocialViews.SectionMap.Sec> arrayList = new ArrayList();
        int i = 0;
        for (SocialViews.SectionMap.Sec sec : SocialViews.SectionMap.SECS) {
            if ((this.zoneMapGame == null || sec.game.equals(this.zoneMapGame)) && (this.zoneMapGame != null || this.zoneBySec.containsKey(sec.level) || (territoryOf(sec.level) != null && territoryOf(sec.level).optJSONObject("owner") != null))) {
                arrayList.add(sec);
            }
        }
        arrayList.sort(new Comparator() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda16
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return SocialPage.this.m10903lambda$buildLocationsList$221$rustalkertsSocialPage((SocialViews.SectionMap.Sec) obj, (SocialViews.SectionMap.Sec) obj2);
            }
        });
        if (arrayList.isEmpty()) {
            linearLayout.addView(empty("Сейчас никто не играет и ни одна территория не занята — выберите игру над картой, чтобы увидеть все её локации"));
        }
        for (SocialViews.SectionMap.Sec sec2 : arrayList) {
            List<JSONObject> list = this.zoneBySec.get(sec2.level);
            int size = list == null ? i : list.size();
            JSONObject territoryOf = territoryOf(sec2.level);
            JSONObject optJSONObject = territoryOf == null ? null : territoryOf.optJSONObject("owner");
            JSONObject optJSONObject2 = territoryOf != null ? territoryOf.optJSONObject("leader") : null;
            LinearLayout linearLayout2 = new LinearLayout(this.ctx);
            linearLayout2.setOrientation(i);
            linearLayout2.setGravity(16);
            linearLayout2.setBackground(new HubViews.Panel(this.ctx, sec2.level.equals(this.zoneLevel), -535094762, -401468912));
            linearLayout2.setPadding(px(8.0f), px(6.0f), px(10.0f), px(6.0f));
            int clanColor = optJSONObject != null ? SocialArt.clanColor(optJSONObject.optInt("color")) : i;
            linearLayout2.addView(placeDot(size, HubViews.gameColor(sec2.game), clanColor), new LinearLayout.LayoutParams(px(40.0f), px(40.0f)));
            LinearLayout linearLayout3 = new LinearLayout(this.ctx);
            linearLayout3.setOrientation(1);
            linearLayout3.addView(text(SocialViews.SectionMap.nameOf(sec2.level), 14.0f, -1186094, true));
            linearLayout3.addView(text((size > 0 ? "● " + size + " в игре" : "сейчас никого") + (this.zoneMapGame == null ? " · " + gameName(sec2.game) : ""), 11.0f, size > 0 ? -9708437 : -7567756, size > 0 ? 1 : i));
            String str = optJSONObject != null ? "Держит [" + optJSONObject.optString("tag") + "] " + optJSONObject.optString("name") : "Ничья земля";
            if (optJSONObject2 != null && (optJSONObject == null || !optJSONObject2.optString("id").equals(optJSONObject.optString("id")))) {
                str = str + " · за неделю лидирует [" + optJSONObject2.optString("tag") + "]";
            }
            if (optJSONObject == null) {
                clanColor = -7567756;
            }
            TextView text = text(str, 11.0f, clanColor, false);
            text.setSingleLine(true);
            text.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout3.addView(text);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams.leftMargin = px(10.0f);
            linearLayout2.addView(linearLayout3, layoutParams);
            final String str2 = sec2.level;
            linearLayout2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda17
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10904lambda$buildLocationsList$222$rustalkertsSocialPage(str2, view);
                }
            });
            pressable(linearLayout2);
            linearLayout.addView(linearLayout2, rowLp());
            i = 0;
        }
    }

    /* renamed from: lambda$buildLocationsList$221$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ int m10903lambda$buildLocationsList$221$rustalkertsSocialPage(SocialViews.SectionMap.Sec sec, SocialViews.SectionMap.Sec sec2) {
        int size = this.zoneBySec.containsKey(sec.level) ? this.zoneBySec.get(sec.level).size() : 0;
        int size2 = this.zoneBySec.containsKey(sec2.level) ? this.zoneBySec.get(sec2.level).size() : 0;
        return size2 != size ? size2 - size : SocialViews.SectionMap.nameOf(sec.level).compareTo(SocialViews.SectionMap.nameOf(sec2.level));
    }

    /* renamed from: lambda$buildLocationsList$222$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10904lambda$buildLocationsList$222$rustalkertsSocialPage(String str, View view) {
        this.zoneLevel = str;
        renderZone();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v21, types: [android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r2v22 */
    /* JADX WARN: Type inference failed for: r2v54 */
    /* JADX WARN: Type inference failed for: r2v55 */
    /* JADX WARN: Type inference failed for: r2v62 */
    /* JADX WARN: Type inference failed for: r31v0, types: [ru.stalker.ts.SocialPage] */
    /* JADX WARN: Type inference failed for: r32v0, types: [android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r3v0, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r3v2, types: [android.view.View, android.widget.LinearLayout] */
    private void buildLocationCard(LinearLayout linearLayout, String str, List<JSONObject> list, boolean z) {
        String str2;
        String str3;
        String str4;
        long j;
        long j2;
        int min;
        long j3;
        LinearLayout.LayoutParams layoutParams;
        String str5;
        SocialViews.SectionMap.Sec find = SocialViews.SectionMap.find(str);
        String str6 = find != null ? find.game : this.zoneMapGame;
        ?? linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        JSONObject territoryOf = territoryOf(str);
        JSONObject optJSONObject = territoryOf == null ? null : territoryOf.optJSONObject("owner");
        int clanColor = optJSONObject != null ? SocialArt.clanColor(optJSONObject.optInt("color")) : -1712282316;
        int size = list == null ? 0 : list.size();
        linearLayout2.addView(placeDot(size, HubViews.gameColor(str6), optJSONObject != null ? clanColor : 0), new LinearLayout.LayoutParams(px(38.0f), px(38.0f)));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        String str7 = "";
        if (str6 == null) {
            str2 = "";
        } else {
            str2 = gameName(str6).toUpperCase(SocialViews.RU) + " · ";
        }
        if (territoryOf != null && contested(territoryOf)) {
            str7 = "  ·  ИДЁТ БОРЬБА";
        }
        TextView text = text(str2 + "ЛОКАЦИЯ" + str7, 9.0f, (territoryOf == null || !contested(territoryOf)) ? -11347768 : -34212, true);
        text.setLetterSpacing(0.16f);
        linearLayout3.addView(text);
        TextView text2 = text(SocialViews.SectionMap.nameOf(str).toUpperCase(SocialViews.RU), z ? 16.0f : 19.0f, -1186094, true);
        text2.setLetterSpacing(0.06f);
        text2.setSingleLine(true);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout3.addView(text2);
        if (size > 0) {
            str3 = "● " + size + " " + SocialViews.plural(size, "сталкер", "сталкера", "сталкеров") + " в игре";
        } else {
            str3 = "сейчас никого в игре";
        }
        linearLayout3.addView(text(str3, 11.0f, size > 0 ? -9708437 : -7567756, size > 0));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams2.leftMargin = px(8.0f);
        linearLayout2.addView(linearLayout3, layoutParams2);
        TextView text3 = text("✕", 17.0f, -7567756, true);
        text3.setPadding(px(10.0f), px(2.0f), px(2.0f), px(6.0f));
        text3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda469
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10900lambda$buildLocationCard$223$rustalkertsSocialPage(view);
            }
        });
        linearLayout2.addView(text3);
        linearLayout2.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        linearLayout.addView(linearLayout2);
        ?? linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(1);
        ?? linearLayout5 = new LinearLayout(this.ctx);
        linearLayout5.setOrientation(0);
        linearLayout5.setGravity(16);
        linearLayout5.setBackground(new HubViews.Panel(this.ctx, false, -535094762, -401468912));
        linearLayout5.setPadding(px(10.0f), px(6.0f), px(10.0f), px(6.0f));
        if (optJSONObject != null) {
            linearLayout5.addView(new SocialViews.Hex(this.ctx, optJSONObject.optInt("emblem"), optJSONObject.optInt("color")), new LinearLayout.LayoutParams(px(z ? 30.0f : 38.0f), px(z ? 35.0f : 44.0f)));
            LinearLayout linearLayout6 = new LinearLayout(this.ctx);
            linearLayout6.setOrientation(1);
            TextView text4 = text("[" + optJSONObject.optString("tag") + "] " + optJSONObject.optString("name"), z ? 13.0f : 14.0f, clanColor, true);
            text4.setSingleLine(true);
            text4.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout6.addView(text4);
            linearLayout6.addView(text("Держит территорию: бойцам здесь +5 % опыта  ›", 10.5f, -3159884, false));
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams3.leftMargin = px(9.0f);
            linearLayout5.addView(linearLayout6, layoutParams3);
            final String optString = optJSONObject.optString("id");
            linearLayout5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda470
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10902lambda$buildLocationCard$225$rustalkertsSocialPage(optString, view);
                }
            });
            pressable(linearLayout5);
        } else {
            linearLayout5.addView(text("Ничья земля. Клан, набравший больше всех влияния за неделю, поставит здесь свой флаг", 11.5f, -7567756, false));
        }
        LinearLayout.LayoutParams rowLp = rowLp();
        rowLp.topMargin = px(7.0f);
        linearLayout4.addView(linearLayout5, rowLp);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams4.topMargin = px(8.0f);
        JSONObject jSONObject = this.terrData;
        if (jSONObject == null) {
            str4 = null;
        } else {
            str4 = "до итогов " + until(jSONObject.optLong("weekLeft"));
        }
        linearLayout4.addView(header("Влияние кланов", str4), layoutParams4);
        JSONArray optJSONArray = territoryOf == null ? null : territoryOf.optJSONArray("top");
        JSONObject jSONObject2 = this.me;
        String optString2 = (jSONObject2 == null || jSONObject2.optJSONObject("clan") == null) ? null : this.me.optJSONObject("clan").optString("id");
        long optLong = territoryOf == null ? 0L : territoryOf.optLong("mine");
        if (optJSONArray != null) {
            j2 = 1;
            int i = 0;
            j = 0;
            linearLayout4 = linearLayout4;
            while (i < optJSONArray.length()) {
                Object obj = linearLayout4;
                j2 = Math.max(j2, optJSONArray.optJSONObject(i).optLong("points"));
                if (optJSONArray.optJSONObject(i).optString("id").equals(optString2)) {
                    optLong = Math.max(optLong, optJSONArray.optJSONObject(i).optLong("points"));
                }
                i++;
                linearLayout4 = obj;
            }
        } else {
            j = 0;
            j2 = 1;
        }
        LinearLayout linearLayout7 = linearLayout4;
        long max = Math.max(j2, optLong);
        if (optJSONArray == null) {
            min = 0;
        } else {
            min = Math.min(optJSONArray.length(), z ? 4 : optJSONArray.length());
        }
        int i2 = 0;
        boolean z2 = false;
        while (i2 < min) {
            JSONObject optJSONObject2 = optJSONArray.optJSONObject(i2);
            boolean equals = optJSONObject2.optString("id").equals(optString2);
            int i3 = min;
            LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, px(22.0f));
            layoutParams5.topMargin = px(4.0f);
            int i4 = i2 + 1;
            linearLayout7.addView(new SocialViews.InfluenceBar(this.ctx, i4 + ". [" + optJSONObject2.optString("tag") + "] " + optJSONObject2.optString("name"), optJSONObject2.optLong("points"), max, SocialArt.clanColor(optJSONObject2.optInt("color")), equals), layoutParams5);
            z2 |= equals;
            min = i3;
            i2 = i4;
        }
        if (optString2 == null || z2 || optLong <= j) {
            j3 = optLong;
        } else {
            LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, px(22.0f));
            layoutParams6.topMargin = px(4.0f);
            j3 = optLong;
            linearLayout7.addView(new SocialViews.InfluenceBar(this.ctx, "Ваш клан", j3, max, SocialArt.clanColor(this.me.optJSONObject("clan").optInt("color")), true), layoutParams6);
        }
        if (optJSONArray == null || optJSONArray.length() == 0) {
            linearLayout7.addView(empty("За локацию на этой неделе ещё никто не бьётся — первый клан, чьи бойцы поиграют здесь, станет лидером"));
        } else if (optString2 != null) {
            long optLong2 = optJSONArray.optJSONObject(0).optLong("points");
            boolean equals2 = optJSONArray.optJSONObject(0).optString("id").equals(optString2);
            if (equals2) {
                str5 = "Ваш клан лидирует — удержите до конца недели, и флаг ваш";
            } else {
                str5 = "Вашему клану до лидерства: " + ShopPage.fmt(Math.max(j, (optLong2 - j3) + 1)) + " влияния. Влияние — опыт бойцов, заработанный на этой локации";
            }
            TextView text5 = text(str5, 11.0f, equals2 ? -9708437 : -1006284, false);
            text5.setPadding(0, px(5.0f), 0, 0);
            linearLayout7.addView(text5);
        } else {
            TextView text6 = text("Влияние — опыт бойцов клана на этой локации. Вступите в клан, чтобы бороться за территорию", 11.0f, -7567756, false);
            text6.setPadding(0, px(5.0f), 0, 0);
            linearLayout7.addView(text6);
        }
        LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams7.topMargin = px(8.0f);
        linearLayout7.addView(header("Сейчас здесь", String.valueOf(size)), layoutParams7);
        if (list == null || list.isEmpty()) {
            linearLayout7.addView(empty("Никого в игре на этой локации"));
        } else {
            Iterator<JSONObject> it = list.iterator();
            while (it.hasNext()) {
                linearLayout7.addView(personRow(it.next(), null, null), rowLp());
            }
        }
        if (z) {
            layoutParams = new LinearLayout.LayoutParams(-1, -2);
        } else {
            layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        }
        layoutParams.topMargin = px(4.0f);
        linearLayout.addView(scroll(linearLayout7), layoutParams);
    }

    /* renamed from: lambda$buildLocationCard$223$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10900lambda$buildLocationCard$223$rustalkertsSocialPage(View view) {
        this.zoneLevel = null;
        renderZone();
    }

    /* renamed from: lambda$buildLocationCard$225$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10902lambda$buildLocationCard$225$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda166
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10901lambda$buildLocationCard$224$rustalkertsSocialPage(str);
            }
        });
    }

    private void loadWars() {
        String str;
        JSONObject jSONObject = this.me;
        if (jSONObject != null) {
            str = "&me=" + jSONObject.optString("id");
        } else {
            str = "";
        }
        final String str2 = "territories?g=all" + str;
        this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda88
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11057lambda$loadWars$227$rustalkertsSocialPage(str2);
            }
        });
    }

    /* renamed from: lambda$loadWars$227$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11057lambda$loadWars$227$rustalkertsSocialPage(String str) {
        final ShopApi.Reply reply;
        final ShopApi.Reply reply2 = null;
        try {
            reply = SocialApi.get("wars");
        } catch (Exception unused) {
            reply = null;
        }
        try {
            reply2 = SocialApi.get(str);
        } catch (Exception unused2) {
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda145
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11056lambda$loadWars$226$rustalkertsSocialPage(reply, reply2);
            }
        });
    }

    /* renamed from: lambda$loadWars$226$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11056lambda$loadWars$226$rustalkertsSocialPage(ShopApi.Reply reply, ShopApi.Reply reply2) {
        if (reply != null && reply.ok()) {
            this.warsData = reply.body;
        }
        if (reply2 != null && reply2.ok()) {
            this.terrData = reply2.body;
        }
        Runnable runnable = this.current;
        if (runnable == this.zoneScreen && this.zone != null) {
            renderZone();
        } else {
            if (runnable != this.hubScreen || this.zone == null || reply2 == null || !reply2.ok()) {
                return;
            }
            renderHub();
        }
    }

    private void loadFeed() {
        JSONObject jSONObject = this.me;
        if (jSONObject == null) {
            return;
        }
        final String str = "feed?id=" + jSONObject.optString("id");
        this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda90
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11041lambda$loadFeed$229$rustalkertsSocialPage(str);
            }
        });
    }

    /* renamed from: lambda$loadFeed$229$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11041lambda$loadFeed$229$rustalkertsSocialPage(String str) {
        final ShopApi.Reply reply;
        try {
            reply = SocialApi.get(str);
        } catch (Exception unused) {
            reply = null;
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda514
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11040lambda$loadFeed$228$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$loadFeed$228$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11040lambda$loadFeed$228$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            return;
        }
        JSONArray optJSONArray = reply.body.optJSONArray("list");
        this.feedData = optJSONArray;
        if (optJSONArray == null) {
            this.feedData = new JSONArray();
        }
        Runnable runnable = this.current;
        if (runnable == this.zoneScreen && this.zoneChip == 3 && this.zone != null) {
            renderZone();
        } else if (runnable == this.hubScreen && this.airMine && this.zone != null) {
            renderHub();
        }
    }

    private static String feedText(JSONObject jSONObject) {
        JSONObject optJSONObject;
        optJSONObject = jSONObject.optJSONObject("data");
        if (optJSONObject == null) {
            optJSONObject = new JSONObject();
        }
        String optString = jSONObject.optString("kind");
        optString.hashCode();
        switch (optString) {
            case "friend":
                return "теперь дружит с «" + optJSONObject.optString("nick") + "»";
            case "daily_all":
                return "закрыл все контракты дня · бонус +" + optJSONObject.optInt("xp");
            case "streak":
                return "забирает паёк " + optJSONObject.optInt("days") + " дней подряд";
            case "contract":
                return "закрыл " + (optJSONObject.optBoolean("weekly") ? "недельный " : "") + "контракт «" + optJSONObject.optString("title") + "» · +" + optJSONObject.optInt("xp") + " опыта";
            case "weekly_all":
                return "закрыл все контракты недели · бонус +" + optJSONObject.optInt("xp");
            case "clan_join":
                return "вступил в клан [" + optJSONObject.optString("tag") + "] " + optJSONObject.optString("clan");
            case "gift":
                if (!"coins".equals(optJSONObject.optString("kind"))) {
                    return "отправил подарок сталкеру «" + optJSONObject.optString("to") + "»";
                }
                return "подарил «" + optJSONObject.optString("to") + "» " + optJSONObject.optInt("qty") + " жетонов";
            case "rank":
                return "получил звание «" + optJSONObject.optString("title") + "» (ур. " + optJSONObject.optInt("level") + ")";
            case "story":
                return "получил сюжетную награду «" + optJSONObject.optString("title") + "» в " + gameIn(optJSONObject.optString("game"));
            case "clan_new":
                return "основал клан [" + optJSONObject.optString("tag") + "] " + optJSONObject.optString("clan");
            default:
                return "был в эфире";
        }
    }

    private static String feedAgo(long j) {
        long max = Math.max(0L, (System.currentTimeMillis() - j) / 60000);
        if (max < 1) {
            return "только что";
        }
        if (max < 60) {
            return max + " мин назад";
        }
        if (max < 1440) {
            return (max / 60) + " ч назад";
        }
        return (max / 1440) + " дн. назад";
    }

    private View feedRow(JSONObject jSONObject) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setBackground(new HubViews.Panel(this.ctx, false, -535094762, -401468912));
        linearLayout.setPadding(px(10.0f), px(6.0f), px(10.0f), px(6.0f));
        linearLayout.addView(SocialViews.avatarOf(this.ctx, 0, jSONObject), new LinearLayout.LayoutParams(px(36.0f), px(36.0f)));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        spannableStringBuilder.append((CharSequence) (jSONObject.optBoolean("self") ? "Вы" : jSONObject.optString("nick")));
        spannableStringBuilder.setSpan(new ForegroundColorSpan(-13702), 0, spannableStringBuilder.length(), 0);
        spannableStringBuilder.append((CharSequence) " ").append((CharSequence) feedText(jSONObject));
        TextView text = text("", 12.5f, -1186094, false);
        text.setText(spannableStringBuilder);
        text.setMaxLines(2);
        text.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(text);
        linearLayout2.addView(text(feedAgo(jSONObject.optLong("at")), 10.5f, -7567756, false));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.leftMargin = px(10.0f);
        linearLayout.addView(linearLayout2, layoutParams);
        final String optString = jSONObject.optString("profile");
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda468
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10982lambda$feedRow$231$rustalkertsSocialPage(optString, view);
            }
        });
        pressable(linearLayout);
        return linearLayout;
    }

    /* renamed from: lambda$feedRow$231$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10982lambda$feedRow$231$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10981lambda$feedRow$230$rustalkertsSocialPage(str);
            }
        });
    }

    private View createBanner() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setBackground(new HubViews.Panel(this.ctx, false, -535094762, -401468912));
        linearLayout.setPadding(px(14.0f), px(8.0f), px(10.0f), px(8.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.addView(text("ВАС ЕЩЁ НЕТ В ЗОНЕ", 12.0f, -1006284, true));
        TextView text = text("Создайте сталкера — друзья увидят, где вы играете, и смогут дарить снаряжение", 11.5f, -3159884, false);
        text.setMaxLines(2);
        linearLayout2.addView(text);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Создать", true);
        plate.textDp = 13.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda247
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10976lambda$createBanner$232$rustalkertsSocialPage(view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(120.0f), px(40.0f));
        layoutParams.leftMargin = px(8.0f);
        linearLayout.addView(plate, layoutParams);
        return linearLayout;
    }

    /* renamed from: lambda$createBanner$232$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10976lambda$createBanner$232$rustalkertsSocialPage(View view) {
        go(new SocialPage$$ExternalSyntheticLambda37(this));
    }

    private View personRow(final JSONObject jSONObject, String str, final Runnable runnable) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        boolean optBoolean = jSONObject.optBoolean("friend");
        linearLayout.setBackground(new HubViews.Panel(this.ctx, false, -535094762, -401468912));
        linearLayout.setPadding(px(10.0f), px(5.0f), px(10.0f), px(5.0f));
        SocialViews.Avatar avatarOf = SocialViews.avatarOf(this.ctx, 0, jSONObject);
        avatarOf.state = SocialViews.stateOf(jSONObject);
        linearLayout.addView(avatarOf, new LinearLayout.LayoutParams(px(40.0f), px(40.0f)));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        TextView text = text(jSONObject.optString("nick"), 14.0f, HubViews.nickColor(jSONObject, -1186094), true);
        text.setSingleLine(true);
        text.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout3.addView(text);
        JSONObject optJSONObject = jSONObject.optJSONObject("clan");
        if (optJSONObject != null) {
            linearLayout3.addView(tag(optJSONObject.optString("tag"), SocialArt.clanColor(optJSONObject.optInt("color"))), lpLeft(5));
        }
        linearLayout3.addView(new SocialViews.LevelChip(this.ctx, Math.max(1, jSONObject.optInt("level", 1))), lpLeft(5));
        JSONObject optJSONObject2 = jSONObject.optJSONObject("mp");
        if (optJSONObject2 != null && optJSONObject2.optInt("matches") > 0) {
            linearLayout3.addView(new MpHq.RankBadge(this.ctx, MpHq.rankOf(optJSONObject2.optLong("points"))), lpLeftSized(5, 18, 18));
        }
        if (optBoolean) {
            ImageView imageView = new ImageView(this.ctx);
            imageView.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_cl_star));
            imageView.setColorFilter(-1006284);
            linearLayout3.addView(imageView, lpLeftSized(5, 12, 12));
        }
        linearLayout2.addView(linearLayout3);
        int stateOf = SocialViews.stateOf(jSONObject);
        TextView text2 = text((stateOf == 2 ? "● " : "") + statusLine(jSONObject), 11.0f, stateOf == 2 ? -9708437 : stateOf == 1 ? -2050987 : -7567756, stateOf > 0);
        text2.setSingleLine(true);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(text2);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.leftMargin = px(10.0f);
        linearLayout.addView(linearLayout2, layoutParams);
        if (str != null) {
            SocialViews.Plate plate = new SocialViews.Plate(this.ctx, str, true);
            plate.textDp = 12.0f;
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda458
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    runnable.run();
                }
            });
            linearLayout.addView(plate, new LinearLayout.LayoutParams(px(104.0f), px(34.0f)));
        } else {
            ImageView imageView2 = new ImageView(this.ctx);
            imageView2.setImageBitmap(SocialArt.patch(this.ctx, jSONObject.optString("faction")));
            linearLayout.addView(imageView2, lpLeftSized(TAB_CONTRACTS, 28, 28));
            JSONObject optJSONObject3 = jSONObject.optJSONObject("online");
            if (optJSONObject3 != null) {
                linearLayout.addView(gameBadge(optJSONObject3.optString("game")), lpLeft(8));
            }
        }
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda459
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11088lambda$personRow$235$rustalkertsSocialPage(jSONObject, view);
            }
        });
        pressable(linearLayout);
        return linearLayout;
    }

    /* renamed from: lambda$personRow$234$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11087lambda$personRow$234$rustalkertsSocialPage(JSONObject jSONObject) {
        m11234lambda$showTop$290$rustalkertsSocialPage(jSONObject.optString("id"));
    }

    /* renamed from: lambda$personRow$235$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11088lambda$personRow$235$rustalkertsSocialPage(final JSONObject jSONObject, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda143
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11087lambda$personRow$234$rustalkertsSocialPage(jSONObject);
            }
        });
    }

    private TextView gameBadge(String str) {
        String str2;
        boolean equals = "soc".equals(str);
        boolean equals2 = "cs".equals(str);
        boolean equals3 = "anomaly".equals(str);
        boolean equals4 = "ns".equals(str);
        boolean equals5 = "ts".equals(str);
        if (equals) {
            str2 = "ТЧ";
        } else {
            str2 = equals2 ? "ЧН" : equals3 ? "АН" : equals4 ? "НС" : equals5 ? "TS" : "ЗП";
        }
        TextView text = text(str2, 9.0f, equals ? -6564758 : equals2 ? -7350017 : equals3 ? -2843649 : equals4 ? -1526166 : equals5 ? -2506342 : -1013138, true);
        text.setLetterSpacing(0.08f);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(px(2.0f));
        gradientDrawable.setColor(equals ? 345756778 : equals3 ? 347492334 : 343721200);
        gradientDrawable.setStroke(px(1.0f), equals ? 1939592298 : equals3 ? 1941327854 : 1937556720);
        text.setBackground(gradientDrawable);
        text.setPadding(px(5.0f), px(1.0f), px(5.0f), px(2.0f));
        return text;
    }

    private TextView tag(String str, int i) {
        TextView text = text(str, 9.0f, i, true);
        text.setLetterSpacing(0.06f);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(px(2.0f));
        int i2 = i & 16777215;
        gradientDrawable.setColor(570425344 | i2);
        gradientDrawable.setStroke(px(1.0f), i2 | 1711276032);
        text.setBackground(gradientDrawable);
        text.setPadding(px(4.0f), 0, px(4.0f), px(1.0f));
        return text;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: buildDossier, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public void m11234lambda$showTop$290$rustalkertsSocialPage(final String str) {
        String str2;
        JSONObject jSONObject = this.me;
        if (jSONObject != null && str.equals(jSONObject.optString("id"))) {
            this.tab = 1;
            this.tabs.sel = 1;
            this.tabs.invalidate();
        }
        setLoading("Поднимаю личное дело…");
        JSONObject jSONObject2 = this.me;
        if (jSONObject2 != null) {
            str2 = "&me=" + jSONObject2.optString("id");
        } else {
            str2 = "";
        }
        call(false, "profile?id=" + str + str2, null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda212
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10872lambda$buildDossier$237$rustalkertsSocialPage(str, reply);
            }
        });
    }

    /* renamed from: lambda$buildDossier$237$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10872lambda$buildDossier$237$rustalkertsSocialPage(final String str, ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            setError(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda416
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m10871lambda$buildDossier$236$rustalkertsSocialPage(str);
                }
            });
        } else {
            renderDossier(reply.body);
        }
    }

    private void renderDossier(JSONObject jSONObject) {
        int max;
        boolean z;
        FrameLayout frameLayout;
        int i;
        String str;
        int[] iArr;
        String str2;
        String str3;
        String str4;
        int i2;
        boolean z2;
        final String str5;
        String optString;
        String str6;
        String optString2;
        String str7;
        String str8;
        String str9;
        String str10;
        final JSONObject optJSONObject = jSONObject.optJSONObject("profile");
        if (optJSONObject == null) {
            return;
        }
        String optString3 = jSONObject.optString("rel", "none");
        final boolean equals = "self".equals(optString3);
        JSONObject optJSONObject2 = jSONObject.optJSONObject("stats");
        FrameLayout panel = panel();
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setGravity(1);
        SocialViews.Avatar avatar = new SocialViews.Avatar(this.ctx, 2, optJSONObject.optInt("portrait", 1));
        avatar.look = HubViews.frameKey(optJSONObject);
        FrameLayout frameLayout2 = new FrameLayout(this.ctx);
        frameLayout2.addView(avatar, new FrameLayout.LayoutParams(-1, -1));
        JSONObject optJSONObject3 = jSONObject.optJSONObject("level");
        if (optJSONObject3 == null) {
            max = Math.max(1, optJSONObject.optInt("level", 1));
        } else {
            max = optJSONObject3.optInt("level", 1);
        }
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageBitmap(SocialArt.res(this.ctx, "sc_stamp_r" + (SocialArt.rankIdx(max) + 1)));
        imageView.setRotation(-9.0f);
        imageView.setAlpha(0.92f);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(px(96.0f), px(48.0f), 8388693);
        layoutParams.setMargins(0, 0, px(4.0f), px(6.0f));
        frameLayout2.addView(imageView, layoutParams);
        linearLayout2.addView(frameLayout2, new LinearLayout.LayoutParams(px(196.0f), px(138.0f)));
        String optString4 = optJSONObject.optString("id");
        View dogTag = new SocialViews.DogTag(this.ctx, optJSONObject.optString("nick"), String.format(SocialViews.RU, "№ %04d", Integer.valueOf((int) (Long.parseLong(optString4.substring(0, TAB_CONTRACTS), 16) % 10000))));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(px(186.0f), px(68.0f));
        layoutParams2.topMargin = px(2.0f);
        linearLayout2.addView(dogTag, layoutParams2);
        int stateOf = SocialViews.stateOf(optJSONObject);
        if (equals && stateOf == 0) {
            try {
                JSONObject jSONObject2 = new JSONObject();
                jSONObject2.put("game", "ts");
                jSONObject2.put("state", "launcher");
                optJSONObject.put("online", jSONObject2);
            } catch (Exception unused) {
            }
            stateOf = 1;
        }
        if (stateOf == 2) {
            frameLayout = panel;
            i = -3868742;
            z = true;
        } else {
            z = true;
            if (stateOf == 1) {
                frameLayout = panel;
                i = -795488;
            } else {
                frameLayout = panel;
                i = -7567756;
            }
        }
        TextView text = text("", 10.5f, i, z);
        text.setLetterSpacing(0.1f);
        text.setGravity(17);
        if (stateOf <= 0) {
            str = "";
        } else {
            str = "● ";
        }
        text.setText(str + statusLine(optJSONObject).toUpperCase(SocialViews.RU));
        text.setSingleLine(true);
        text.setEllipsize(TextUtils.TruncateAt.END);
        GradientDrawable.Orientation orientation = GradientDrawable.Orientation.TOP_BOTTOM;
        if (stateOf == 2) {
            iArr = new int[]{1797811752, -2146157548};
        } else {
            iArr = stateOf == 1 ? new int[]{1517181464, 1882992652} : new int[]{1076899888, 1343756312};
        }
        GradientDrawable gradientDrawable = new GradientDrawable(orientation, iArr);
        gradientDrawable.setStroke(px(1.0f), stateOf == 2 ? -1720984469 : stateOf == 1 ? -1713327019 : 1090519039);
        text.setBackground(gradientDrawable);
        text.setPadding(px(6.0f), 0, px(6.0f), 0);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(px(186.0f), px(30.0f));
        layoutParams3.topMargin = px(6.0f);
        linearLayout2.addView(text, layoutParams3);
        TextView text2 = text("В ЗОНЕ С " + date(optJSONObject.optLong("since")).toUpperCase(SocialViews.RU), 9.5f, -7567756, true);
        text2.setLetterSpacing(0.12f);
        text2.setGravity(17);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams4.topMargin = px(7.0f);
        linearLayout2.addView(text2, layoutParams4);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(px(200.0f), -1));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        JSONArray optJSONArray = optJSONObject.optJSONArray("games");
        StringBuilder sb = new StringBuilder();
        if (optJSONArray != null) {
            for (int i3 = 0; i3 < optJSONArray.length(); i3++) {
                if (sb.length() > 0) {
                    sb.append(" И ");
                }
                sb.append("«" + gameName(optJSONArray.optString(i3)).toUpperCase(SocialViews.RU) + "»");
            }
        }
        if (optJSONObject.optBoolean("unranked")) {
            str2 = " · ВНЕ РЕЙТИНГА";
        } else {
            str2 = optJSONObject.optBoolean("mods") ? " · С МОДАМИ" : "";
        }
        TextView text3 = text("СТАЛКЕР" + (sb.length() > 0 ? " · " + String.valueOf(sb) : "") + str2, 9.5f, -11347768, true);
        text3.setLetterSpacing(0.22f);
        text3.setSingleLine(true);
        text3.setEllipsize(TextUtils.TruncateAt.END);
        if (!str2.isEmpty()) {
            text3.setText(String.valueOf(text3.getText()) + "  ⓘ");
            final JSONObject optJSONObject4 = optJSONObject.optJSONObject("rankWhy");
            text3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda42
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11149lambda$renderDossier$238$rustalkertsSocialPage(optJSONObject4, view);
                }
            });
        }
        linearLayout3.addView(text3);
        TextView text4 = text(optJSONObject.optString("nick").toUpperCase(SocialViews.RU), 34.0f, -1186094, true);
        text4.setLetterSpacing(0.05f);
        text4.setShadowLayer(px(10.0f), 0.0f, px(2.0f), -872415232);
        text4.setSingleLine(true);
        text4.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout3.addView(text4);
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        int factionIdx = SocialArt.factionIdx(optJSONObject.optString("faction"));
        ImageView imageView2 = new ImageView(this.ctx);
        imageView2.setImageBitmap(SocialArt.patch(this.ctx, optJSONObject.optString("faction")));
        linearLayout4.addView(imageView2, new LinearLayout.LayoutParams(px(32.0f), px(32.0f)));
        TextView text5 = text(SocialArt.FACTION_NAMES[factionIdx].toUpperCase(SocialViews.RU), 12.0f, SocialArt.FACTION_COLORS[factionIdx], true);
        text5.setLetterSpacing(0.16f);
        linearLayout4.addView(text5, lpLeft(TAB_COOP));
        JSONObject optJSONObject5 = optJSONObject.optJSONObject("clan");
        if (optJSONObject5 != null) {
            LinearLayout linearLayout5 = new LinearLayout(this.ctx);
            linearLayout5.setOrientation(0);
            linearLayout5.setGravity(16);
            str4 = optString4;
            str3 = optString3;
            linearLayout5.setBackground(new HubViews.Panel(this.ctx, false, -535094762, -401468912));
            linearLayout5.setPadding(px(5.0f), px(3.0f), px(10.0f), px(3.0f));
            linearLayout5.addView(new SocialViews.Hex(this.ctx, optJSONObject5.optInt("emblem"), optJSONObject5.optInt("color")), new LinearLayout.LayoutParams(px(24.0f), px(28.0f)));
            String optString5 = optJSONObject5.optString("role");
            TextView text6 = text("[" + optJSONObject5.optString("tag") + "] " + optJSONObject5.optString("name"), 11.5f, -1186094, true);
            text6.setSingleLine(true);
            text6.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout5.addView(text6, lpLeft(TAB_CONTRACTS));
            linearLayout5.addView(text(" · " + roleName(optString5).toLowerCase(SocialViews.RU), 11.0f, -7567756, false));
            final String optString6 = optJSONObject5.optString("id");
            linearLayout5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda43
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11151lambda$renderDossier$240$rustalkertsSocialPage(optString6, view);
                }
            });
            pressable(linearLayout5);
            linearLayout4.addView(linearLayout5, lpLeft(12));
        } else {
            str3 = optString3;
            str4 = optString4;
        }
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams5.topMargin = px(5.0f);
        linearLayout3.addView(linearLayout4, layoutParams5);
        JSONObject optJSONObject6 = jSONObject.optJSONObject("level");
        if (optJSONObject6 != null) {
            SocialViews.XpBar xpBar = new SocialViews.XpBar(this.ctx);
            xpBar.set(optJSONObject6, jSONObject.has("place") ? "#" + jSONObject.optInt("place") + " В РЕЙТИНГЕ" : null);
            LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, px(46.0f));
            layoutParams6.topMargin = px(8.0f);
            linearLayout3.addView(xpBar, layoutParams6);
        }
        JSONObject optJSONObject7 = optJSONObject.optJSONObject("mp");
        if (optJSONObject7 != null) {
            MpHq.BattleStrip battleStrip = new MpHq.BattleStrip(this.ctx);
            battleStrip.mp = optJSONObject7;
            battleStrip.cta = equals ? "В БОЙ  ›" : null;
            battleStrip.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda44
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11153lambda$renderDossier$242$rustalkertsSocialPage(equals, view);
                }
            });
            pressable(battleStrip);
            LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, px(62.0f));
            layoutParams7.topMargin = px(8.0f);
            linearLayout3.addView(battleStrip, layoutParams7);
        }
        String optString7 = optJSONObject.optString("bio");
        if (!optString7.isEmpty()) {
            TextView text7 = text(optString7, 13.0f, -3159884, false);
            text7.setTypeface(SocialArt.COND_IT);
            text7.setPadding(px(10.0f), px(1.0f), 0, px(1.0f));
            text7.setBackground(new LeftBar(-1712282316));
            LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(-2, -2);
            layoutParams8.topMargin = px(8.0f);
            linearLayout3.addView(text7, layoutParams8);
        }
        LinearLayout linearLayout6 = new LinearLayout(this.ctx);
        linearLayout6.setOrientation(0);
        long max2 = Math.max(1L, (System.currentTimeMillis() - optJSONObject.optLong("since")) / 86400000);
        linearLayout6.addView(new SocialViews.Seal(this.ctx, String.valueOf(max2), SocialViews.plural(max2, "день", "дня", "дней")), sealLp(0));
        int optInt = optJSONObject2 == null ? 0 : optJSONObject2.optInt("friends");
        linearLayout6.addView(new SocialViews.Seal(this.ctx, String.valueOf(optInt), SocialViews.plural(optInt, "друг", "друга", "друзей")), sealLp(10));
        linearLayout6.addView(new SocialViews.Seal(this.ctx, String.valueOf(optJSONObject2 == null ? 0 : optJSONObject2.optInt("giftsOut")), "подарил"), sealLp(10));
        linearLayout6.addView(new SocialViews.Seal(this.ctx, String.valueOf(optJSONObject2 == null ? 0 : optJSONObject2.optInt("giftsIn")), "получил"), sealLp(10));
        linearLayout6.addView(new SocialViews.Seal(this.ctx, String.valueOf(optJSONObject2 == null ? 0 : optJSONObject2.optInt("respect")), "уважение"), sealLp(10));
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.ctx);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        horizontalScrollView.setFadingEdgeLength(px(18.0f));
        horizontalScrollView.setHorizontalFadingEdgeEnabled(true);
        horizontalScrollView.addView(linearLayout6);
        LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams9.topMargin = px(9.0f);
        linearLayout3.addView(horizontalScrollView, layoutParams9);
        JSONArray optJSONArray2 = jSONObject.optJSONArray("trophies");
        LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams10.topMargin = px(9.0f);
        linearLayout3.addView(header("Подарки от друзей", null), layoutParams10);
        LinearLayout linearLayout7 = new LinearLayout(this.ctx);
        linearLayout7.setOrientation(0);
        if (optJSONArray2 == null || optJSONArray2.length() == 0) {
            i2 = 0;
            linearLayout7.addView(text(equals ? "Пока пусто. Дарите друзьям — и они ответят тем же" : "Пока никто не дарил — будьте первым", 12.0f, -7567756, false));
        } else {
            for (int i4 = 0; i4 < Math.min(TAB_CONTRACTS, optJSONArray2.length()); i4++) {
                JSONObject optJSONObject8 = optJSONArray2.optJSONObject(i4);
                SocialViews.Tile tile = new SocialViews.Tile(this.ctx, this.icons.get(optJSONObject8.optString("s")), optJSONObject8.optInt("n"));
                LinearLayout.LayoutParams layoutParams11 = new LinearLayout.LayoutParams(px(62.0f), px(52.0f));
                if (i4 > 0) {
                    layoutParams11.leftMargin = px(5.0f);
                }
                linearLayout7.addView(tile, layoutParams11);
            }
            i2 = 0;
        }
        LinearLayout.LayoutParams layoutParams12 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams12.topMargin = px(6.0f);
        linearLayout3.addView(linearLayout7, layoutParams12);
        addReport(linearLayout3, jSONObject);
        View scroll = scroll(linearLayout3);
        LinearLayout.LayoutParams layoutParams13 = new LinearLayout.LayoutParams(i2, -1, 1.0f);
        layoutParams13.setMargins(px(14.0f), i2, px(10.0f), i2);
        linearLayout.addView(scroll, layoutParams13);
        LinearLayout linearLayout8 = new LinearLayout(this.ctx);
        linearLayout8.setOrientation(1);
        if (equals) {
            SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Изменить", true);
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda45
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11155lambda$renderDossier$244$rustalkertsSocialPage(view);
                }
            });
            linearLayout8.addView(plate, new LinearLayout.LayoutParams(-1, px(50.0f)));
            SocialViews.Plate plate2 = new SocialViews.Plate(this.ctx, optJSONObject5 != null ? "Мой клан" : "Кланы", false);
            plate2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda46
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11156lambda$renderDossier$245$rustalkertsSocialPage(view);
                }
            });
            linearLayout8.addView(plate2, plateLp(8));
            z2 = true;
        } else {
            z2 = true;
            SocialViews.Plate plate3 = new SocialViews.Plate(this.ctx, "Подарить", true);
            plate3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda47
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11158lambda$renderDossier$247$rustalkertsSocialPage(optJSONObject, view);
                }
            });
            linearLayout8.addView(plate3, new LinearLayout.LayoutParams(-1, px(50.0f)));
            final String str11 = str3;
            if ("friend".equals(str11)) {
                SocialViews.Plate plate4 = new SocialViews.Plate(this.ctx, "Написать", false);
                str5 = str4;
                plate4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda48
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        SocialPage.this.m11160lambda$renderDossier$249$rustalkertsSocialPage(str5, view);
                    }
                });
                linearLayout8.addView(plate4, plateLp(8));
                JSONObject jSONObject3 = this.me;
                JSONObject optJSONObject9 = jSONObject3 == null ? null : jSONObject3.optJSONObject("clan");
                if (optJSONObject9 == null) {
                    optString = "";
                } else {
                    optString = optJSONObject9.optString("role");
                }
                if (optJSONObject5 == null && ("leader".equals(optString) || "officer".equals(optString))) {
                    SocialViews.Plate plate5 = new SocialViews.Plate(this.ctx, "Позвать в клан", false);
                    plate5.textDp = 13.0f;
                    plate5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda49
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            SocialPage.this.m11162lambda$renderDossier$251$rustalkertsSocialPage(optJSONObject, str5, view);
                        }
                    });
                    linearLayout8.addView(plate5, plateLp(8));
                }
            } else {
                str5 = str4;
            }
            SocialViews.Plate plate6 = new SocialViews.Plate(this.ctx, "friend".equals(str11) ? "✓ В друзьях" : "out".equals(str11) ? "Заявка отправлена" : "in".equals(str11) ? "Принять в друзья" : "В друзья", "in".equals(str11));
            plate6.textDp = 13.0f;
            plate6.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda50
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11167lambda$renderDossier$256$rustalkertsSocialPage(str11, optJSONObject, str5, view);
                }
            });
            linearLayout8.addView(plate6, plateLp(8));
            final boolean z3 = optJSONObject2 != null && optJSONObject2.optBoolean("respectedToday");
            SocialViews.Plate plate7 = new SocialViews.Plate(this.ctx, z3 ? "✓ Уважение выражено" : "+ Уважение", false);
            plate7.textDp = 13.0f;
            if (z3) {
                plate7.setAlpha(0.6f);
            }
            plate7.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda51
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11169lambda$renderDossier$258$rustalkertsSocialPage(z3, str5, optJSONObject, view);
                }
            });
            linearLayout8.addView(plate7, plateLp(8));
        }
        JSONObject optJSONObject10 = optJSONObject.optJSONObject("online");
        JSONObject optJSONObject11 = optJSONObject.optJSONObject("last");
        if (optJSONObject10 == null || optJSONObject10.isNull("level")) {
            str6 = null;
            optString2 = optJSONObject11 != null ? optJSONObject11.optString("level", null) : null;
        } else {
            str6 = null;
            optString2 = optJSONObject10.optString("level", null);
        }
        if (optJSONObject10 == null || optJSONObject10.isNull("levelName")) {
            if (optJSONObject11 != null && !optJSONObject11.isNull("levelName")) {
                str6 = optJSONObject11.optString("levelName", str6);
            }
        } else {
            str6 = optJSONObject10.optString("levelName", str6);
        }
        if (str6 != null) {
            str7 = "state";
            if (optJSONObject10 != null) {
                str8 = "game";
                if (str8.equals(optJSONObject10.optString(str7))) {
                    str9 = "СЕЙЧАС · ";
                    str10 = str9 + str6.toUpperCase(SocialViews.RU);
                }
            } else {
                str8 = "game";
            }
            str9 = "ПОСЛЕДНИЙ СИГНАЛ · ";
            str10 = str9 + str6.toUpperCase(SocialViews.RU);
        } else {
            str10 = "НЕТ СИГНАЛА";
            str7 = "state";
            str8 = "game";
        }
        SocialViews.Pda pda = new SocialViews.Pda(this.ctx, optString2, str10, (optJSONObject10 == null || !str8.equals(optJSONObject10.optString(str7))) ? false : z2);
        LinearLayout.LayoutParams layoutParams14 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams14.topMargin = px(8.0f);
        linearLayout8.addView(pda, layoutParams14);
        linearLayout.addView(linearLayout8, new LinearLayout.LayoutParams(px(200.0f), -1));
        FrameLayout frameLayout3 = frameLayout;
        frameLayout3.addView(linearLayout);
        setScreen(frameLayout3);
    }

    /* renamed from: lambda$renderDossier$238$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11149lambda$renderDossier$238$rustalkertsSocialPage(JSONObject jSONObject, View view) {
        ratingRulesDialog(jSONObject != null ? jSONObject.optString("text", null) : null);
    }

    /* renamed from: lambda$renderDossier$240$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11151lambda$renderDossier$240$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda193
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11150lambda$renderDossier$239$rustalkertsSocialPage(str);
            }
        });
    }

    /* renamed from: lambda$renderDossier$241$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11152lambda$renderDossier$241$rustalkertsSocialPage() {
        buildMpTop(false);
    }

    /* renamed from: lambda$renderDossier$242$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11153lambda$renderDossier$242$rustalkertsSocialPage(boolean z, View view) {
        if (z) {
            this.host.openBattles();
        } else {
            go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda73
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11152lambda$renderDossier$241$rustalkertsSocialPage();
                }
            });
        }
    }

    /* renamed from: lambda$renderDossier$243$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11154lambda$renderDossier$243$rustalkertsSocialPage() {
        buildEditor(false);
    }

    /* renamed from: lambda$renderDossier$244$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11155lambda$renderDossier$244$rustalkertsSocialPage(View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda333
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11154lambda$renderDossier$243$rustalkertsSocialPage();
            }
        });
    }

    /* renamed from: lambda$renderDossier$245$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11156lambda$renderDossier$245$rustalkertsSocialPage(View view) {
        m11078lambda$new$0$rustalkertsSocialPage(4);
    }

    /* renamed from: lambda$renderDossier$246$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11157lambda$renderDossier$246$rustalkertsSocialPage() {
        buildEditor(true);
    }

    /* renamed from: lambda$renderDossier$247$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11158lambda$renderDossier$247$rustalkertsSocialPage(JSONObject jSONObject, View view) {
        if (this.me == null) {
            toast("Сначала создайте сталкера", false);
            go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda65
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11157lambda$renderDossier$246$rustalkertsSocialPage();
                }
            });
            return;
        }
        this.giftTo = jSONObject;
        this.giftItem = null;
        this.giftKind = 0;
        this.giftQty = 1;
        this.giftMsg = "";
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda66
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.buildGift();
            }
        });
    }

    /* renamed from: lambda$renderDossier$249$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11160lambda$renderDossier$249$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda76
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11159lambda$renderDossier$248$rustalkertsSocialPage(str);
            }
        });
    }

    /* renamed from: lambda$renderDossier$251$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11162lambda$renderDossier$251$rustalkertsSocialPage(final JSONObject jSONObject, final String str, View view) {
        confirm("Позвать «" + jSONObject.optString("nick") + "» в ваш клан?", "Позвать", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda296
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11161lambda$renderDossier$250$rustalkertsSocialPage(str, jSONObject);
            }
        });
    }

    /* renamed from: lambda$renderDossier$250$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11161lambda$renderDossier$250$rustalkertsSocialPage(String str, JSONObject jSONObject) {
        m11026lambda$inviteToClan$440$rustalkertsSocialPage(str, jSONObject.optString("nick"));
    }

    /* renamed from: lambda$renderDossier$256$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11167lambda$renderDossier$256$rustalkertsSocialPage(String str, JSONObject jSONObject, final String str2, View view) {
        if (this.me == null) {
            toast("Сначала создайте сталкера", false);
            return;
        }
        if (!"friend".equals(str)) {
            if ("out".equals(str)) {
                friendAction("remove", str2, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda492
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m11165lambda$renderDossier$254$rustalkertsSocialPage(str2);
                    }
                });
                return;
            } else {
                friendAction("in".equals(str) ? "accept" : "add", str2, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda493
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m11166lambda$renderDossier$255$rustalkertsSocialPage(str2);
                    }
                });
                return;
            }
        }
        confirm("Убрать «" + jSONObject.optString("nick") + "» из друзей?", "Убрать", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda491
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11164lambda$renderDossier$253$rustalkertsSocialPage(str2);
            }
        });
    }

    /* renamed from: lambda$renderDossier$253$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11164lambda$renderDossier$253$rustalkertsSocialPage(final String str) {
        friendAction("remove", str, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda415
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11163lambda$renderDossier$252$rustalkertsSocialPage(str);
            }
        });
    }

    /* renamed from: lambda$renderDossier$258$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11169lambda$renderDossier$258$rustalkertsSocialPage(boolean z, final String str, final JSONObject jSONObject, View view) {
        if (this.me == null) {
            toast("Сначала создайте сталкера", false);
        } else if (z) {
            toast("Сегодня вы уже выразили ему уважение. Завтра — снова можно", false);
        } else {
            call(true, "respect", SocialApi.body("target", str), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda505
                @Override // ru.stalker.ts.SocialPage.Reply
                public final void done(ShopApi.Reply reply) {
                    SocialPage.this.m11168lambda$renderDossier$257$rustalkertsSocialPage(jSONObject, str, reply);
                }
            });
        }
    }

    /* renamed from: lambda$renderDossier$257$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11168lambda$renderDossier$257$rustalkertsSocialPage(JSONObject jSONObject, String str, ShopApi.Reply reply) {
        if (reply == null) {
            toast("Нет связи с сервером", false);
            return;
        }
        if (!reply.ok()) {
            toast(SocialApi.error(reply), false);
            return;
        }
        toast("Уважение выражено — у «" + jSONObject.optString("nick") + "» теперь " + reply.body.optInt("respect"), true);
        m11234lambda$showTop$290$rustalkertsSocialPage(str);
    }

    private static String roleName(String str) {
        return "leader".equals(str) ? "Лидер" : "officer".equals(str) ? "Офицер" : "Боец";
    }

    private void friendAction(String str, String str2, final Runnable runnable) {
        call(true, "friends", SocialApi.body("action", str, "target", str2), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda378
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10990lambda$friendAction$259$rustalkertsSocialPage(runnable, reply);
            }
        });
    }

    /* renamed from: lambda$friendAction$259$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10990lambda$friendAction$259$rustalkertsSocialPage(Runnable runnable, ShopApi.Reply reply) {
        if (reply == null) {
            toast("Нет связи с сервером", false);
            return;
        }
        if (!reply.ok()) {
            toast(SocialApi.error(reply), false);
            return;
        }
        String optString = reply.body.optString("rel");
        toast("friend".equals(optString) ? "Теперь вы друзья" : "out".equals(optString) ? "Заявка отправлена" : "Готово", true);
        loadMe(true);
        if (runnable != null) {
            runnable.run();
        }
    }

    private void addReport(LinearLayout linearLayout, final JSONObject jSONObject) {
        if (jSONObject.optJSONObject("totals") == null) {
            return;
        }
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.addView(header("Отчёт по играм", null), new LinearLayout.LayoutParams(0, -2, 1.0f));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(0);
        final FrameLayout frameLayout = new FrameLayout(this.ctx);
        final String[][] strArr = {new String[]{"all", "Все"}, new String[]{"cop", "Зов"}, new String[]{"soc", "Тень"}, new String[]{"cs", "Небо"}, new String[]{"anomaly", "Аномалия"}, new String[]{"ns", "Солянка"}, new String[]{"ts", "True Stalker"}};
        final ArrayList arrayList = new ArrayList();
        for (int i = 0; i < TAB_COOP; i++) {
            final String[] strArr2 = strArr[i];
            TextView chip = chip(strArr2[1], this.dosGame.equals(strArr2[0]), null);
            chip.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda282
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10831lambda$addReport$260$rustalkertsSocialPage(strArr2, strArr, arrayList, frameLayout, jSONObject, view);
                }
            });
            arrayList.add(chip);
            linearLayout3.addView(chip);
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(12.0f);
        linearLayout.addView(linearLayout2, layoutParams);
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.ctx);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        horizontalScrollView.addView(linearLayout3);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.topMargin = px(2.0f);
        linearLayout.addView(horizontalScrollView, layoutParams2);
        frameLayout.addView(reportBody(jSONObject), new FrameLayout.LayoutParams(-1, -2));
        linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(-1, -2));
        addAwards(linearLayout, jSONObject);
    }

    /* renamed from: lambda$addReport$260$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10831lambda$addReport$260$rustalkertsSocialPage(String[] strArr, String[][] strArr2, List list, FrameLayout frameLayout, JSONObject jSONObject, View view) {
        if (this.dosGame.equals(strArr[0])) {
            return;
        }
        this.dosGame = strArr[0];
        for (int i = 0; i < strArr2.length; i++) {
            restyleChip((TextView) list.get(i), strArr2[i][0].equals(this.dosGame));
        }
        swapReport(frameLayout, jSONObject);
    }

    private void swapReport(final FrameLayout frameLayout, JSONObject jSONObject) {
        View reportBody = reportBody(jSONObject);
        for (int i = 0; i < frameLayout.getChildCount(); i++) {
            final View childAt = frameLayout.getChildAt(i);
            childAt.animate().cancel();
            childAt.animate().alpha(0.0f).setDuration(130L).withEndAction(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda132
                @Override // java.lang.Runnable
                public final void run() {
                    frameLayout.removeView(childAt);
                }
            }).start();
        }
        reportBody.setAlpha(0.0f);
        reportBody.setTranslationY(px(8.0f));
        frameLayout.addView(reportBody, new FrameLayout.LayoutParams(-1, -2));
        reportBody.animate().alpha(1.0f).translationY(0.0f).setDuration(220L).setStartDelay(50L).start();
    }

    private View reportBody(JSONObject jSONObject) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        JSONObject optJSONObject = jSONObject.optJSONObject("totals");
        JSONObject optJSONObject2 = optJSONObject == null ? null : optJSONObject.optJSONObject(this.dosGame);
        if (optJSONObject2 != null) {
            if (optJSONObject2.optLong("play_sec") == 0 && optJSONObject2.optLong("kills_stalker") + optJSONObject2.optLong("kills_mutant") == 0) {
                TextView text = text("Отчётов пока нет. Они появятся, когда вы поиграете в " + ("all".equals(this.dosGame) ? "игру" : "«" + gameName(this.dosGame) + "»") + " с этого телефона", 12.0f, -7567756, false);
                text.setPadding(0, px(6.0f), 0, px(4.0f));
                linearLayout.addView(text);
                return linearLayout;
            }
            SocialViews.Grid grid = new SocialViews.Grid(this.ctx, 120, px(52.0f));
            grid.gap = px(5.0f);
            grid.addView(new SocialViews.StatTile(this.ctx, "time", hours(optJSONObject2.optLong("play_sec")), "в Зоне", -1006284));
            grid.addView(new SocialViews.StatTile(this.ctx, "dist", km(optJSONObject2.optLong("dist_m")), "пройдено", -11347768));
            grid.addView(new SocialViews.StatTile(this.ctx, "kill", ShopPage.fmt(optJSONObject2.optLong("kills_stalker")), "сталкеров убито", -1748161));
            grid.addView(new SocialViews.StatTile(this.ctx, "mutant", ShopPage.fmt(optJSONObject2.optLong("kills_mutant")), "мутантов убито", -2065872));
            grid.addView(new SocialViews.StatTile(this.ctx, "art", ShopPage.fmt(optJSONObject2.optLong("artefacts")), "артефактов", -7411457));
            grid.addView(new SocialViews.StatTile(this.ctx, "quest", ShopPage.fmt(optJSONObject2.optLong("quests")), "заданий", -13702));
            grid.addView(new SocialViews.StatTile(this.ctx, "death", ShopPage.fmt(optJSONObject2.optLong("deaths")), "смертей", -5199712));
            grid.addView(new SocialViews.StatTile(this.ctx, "money", big(optJSONObject2.optLong("money_in")), "заработано", -2047904));
            grid.addView(new SocialViews.StatTile(this.ctx, "shot", big(optJSONObject2.optLong("shots")), "выстрелов", -3624816));
            grid.addView(new SocialViews.StatTile(this.ctx, "vodka", ShopPage.fmt(optJSONObject2.optLong("vodka")), "бутылок водки", -6303489));
            grid.addView(new SocialViews.StatTile(this.ctx, "med", ShopPage.fmt(optJSONObject2.optLong("meds")), "аптечек и бинтов", -30080));
            JSONArray optJSONArray = optJSONObject2.optJSONArray("levels");
            grid.addView(new SocialViews.StatTile(this.ctx, "map", String.valueOf(optJSONArray == null ? 0 : optJSONArray.length()), "локаций открыто", -9708437));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.topMargin = px(6.0f);
            linearLayout.addView(grid, layoutParams);
            JSONArray optJSONArray2 = optJSONObject2.optJSONArray("mutants");
            float f = 74.0f;
            if (optJSONArray2 != null && optJSONArray2.length() > 0) {
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams2.topMargin = px(10.0f);
                linearLayout.addView(header("Мутанты", null), layoutParams2);
                LinearLayout linearLayout2 = new LinearLayout(this.ctx);
                linearLayout2.setOrientation(0);
                int i = 0;
                while (i < optJSONArray2.length()) {
                    JSONObject optJSONObject3 = optJSONArray2.optJSONObject(i);
                    LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(px(f), px(92.0f));
                    if (i > 0) {
                        layoutParams3.leftMargin = px(6.0f);
                    }
                    linearLayout2.addView(new SocialViews.MutantCard(this.ctx, optJSONObject3.optString("species"), optJSONObject3.optString("name"), optJSONObject3.optLong("n")), layoutParams3);
                    i++;
                    f = 74.0f;
                }
                HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.ctx);
                horizontalScrollView.setHorizontalScrollBarEnabled(false);
                horizontalScrollView.addView(linearLayout2);
                LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams4.topMargin = px(6.0f);
                linearLayout.addView(horizontalScrollView, layoutParams4);
            }
            JSONArray optJSONArray3 = optJSONObject2.optJSONArray("factions");
            if (optJSONArray3 != null && optJSONArray3.length() > 0) {
                LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams5.topMargin = px(10.0f);
                linearLayout.addView(header("Группировки", "кого убивал"), layoutParams5);
                LinearLayout linearLayout3 = new LinearLayout(this.ctx);
                linearLayout3.setOrientation(0);
                for (int i2 = 0; i2 < optJSONArray3.length(); i2++) {
                    JSONObject optJSONObject4 = optJSONArray3.optJSONObject(i2);
                    LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(px(74.0f), px(92.0f));
                    if (i2 > 0) {
                        layoutParams6.leftMargin = px(6.0f);
                    }
                    linearLayout3.addView(new SocialViews.FactionCard(this.ctx, optJSONObject4.optString("faction"), optJSONObject4.optString("name"), optJSONObject4.optLong("n")), layoutParams6);
                }
                HorizontalScrollView horizontalScrollView2 = new HorizontalScrollView(this.ctx);
                horizontalScrollView2.setHorizontalScrollBarEnabled(false);
                horizontalScrollView2.addView(linearLayout3);
                LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams7.topMargin = px(6.0f);
                linearLayout.addView(horizontalScrollView2, layoutParams7);
            }
        }
        return linearLayout;
    }

    private void addAwards(LinearLayout linearLayout, JSONObject jSONObject) {
        JSONArray optJSONArray = jSONObject.optJSONArray("achievements");
        if (optJSONArray == null || optJSONArray.length() == 0) {
            return;
        }
        JSONObject optJSONObject = jSONObject.optJSONObject("profile");
        this.dossierProfile = optJSONObject == null ? null : optJSONObject.optString("id");
        JSONObject jSONObject2 = this.me;
        JSONObject optJSONObject2 = jSONObject2 == null ? null : jSONObject2.optJSONObject("clan");
        JSONObject optJSONObject3 = optJSONObject == null ? null : optJSONObject.optJSONObject("clan");
        this.dossierClanLeader = (optJSONObject2 == null || optJSONObject3 == null || !"leader".equals(optJSONObject2.optString("role")) || !optJSONObject2.optString("id").equals(optJSONObject3.optString("id")) || "self".equals(jSONObject.optString("rel"))) ? null : optJSONObject2.optString("id");
        final boolean equals = "self".equals(jSONObject.optString("rel"));
        JSONArray optJSONArray2 = optJSONObject == null ? null : optJSONObject.optJSONArray("showcase");
        final ArrayList<String> arrayList = new ArrayList();
        int i = 0;
        if (optJSONArray2 != null) {
            for (int i2 = 0; i2 < optJSONArray2.length(); i2++) {
                arrayList.add(optJSONArray2.optString(i2));
            }
        }
        float f = 96.0f;
        int i3 = 1;
        if (!arrayList.isEmpty() || equals) {
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.topMargin = px(12.0f);
            linearLayout.addView(header("Витрина", arrayList.size() + " из 5"), layoutParams);
            LinearLayout linearLayout2 = new LinearLayout(this.ctx);
            linearLayout2.setOrientation(0);
            linearLayout2.setGravity(16);
            linearLayout2.setBackground(new HubViews.Panel(this.ctx, false, -534636018, -401469944));
            linearLayout2.setPadding(px(10.0f), px(8.0f), px(10.0f), px(8.0f));
            for (String str : arrayList) {
                final JSONObject jSONObject3 = null;
                for (int i4 = i; i4 < optJSONArray.length(); i4++) {
                    if (str.equals(optJSONArray.optJSONObject(i4).optString("id"))) {
                        jSONObject3 = optJSONArray.optJSONObject(i4);
                    }
                }
                if (jSONObject3 != null) {
                    LinearLayout linearLayout3 = new LinearLayout(this.ctx);
                    linearLayout3.setOrientation(i3);
                    linearLayout3.setGravity(i3);
                    SocialViews.Medal medal = new SocialViews.Medal(this.ctx, jSONObject3);
                    medal.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda353
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            SocialPage.this.m10802lambda$addAwards$262$rustalkertsSocialPage(jSONObject3, equals, arrayList, view);
                        }
                    });
                    linearLayout3.addView(medal, new LinearLayout.LayoutParams(px(74.0f), px(96.0f)));
                    if (jSONObject3.has("rare")) {
                        TextView text = text("есть у " + rarePct(jSONObject3.optDouble("rare")), 9.5f, -1006284, true);
                        text.setGravity(17);
                        linearLayout3.addView(text);
                    }
                    linearLayout2.addView(linearLayout3, lpLeft(arrayList.indexOf(str) == 0 ? 0 : 10));
                    i = 0;
                    i3 = 1;
                }
            }
            if (arrayList.isEmpty()) {
                linearLayout2.addView(text("Нажмите на полученную награду ниже — и закрепите её здесь. Витрину видят все, кто открывает ваше досье", 11.5f, -2304574, false));
            }
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams2.bottomMargin = px(4.0f);
            HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.ctx);
            horizontalScrollView.setFillViewport(true);
            horizontalScrollView.setHorizontalFadingEdgeEnabled(true);
            horizontalScrollView.addView(linearLayout2, new FrameLayout.LayoutParams(-2, -2));
            linearLayout.addView(horizontalScrollView, layoutParams2);
        }
        ArrayList<String> arrayList2 = new ArrayList();
        arrayList2.add("ts");
        String[] strArr = {"cop", "soc", "cs", "anomaly", "ns", "ts"};
        for (int i5 = 0; i5 < TAB_CONTRACTS; i5++) {
            String str2 = strArr[i5];
            if (!arrayList2.contains(str2)) {
                arrayList2.add(str2);
            }
        }
        ArrayList<String[]> arrayList3 = new ArrayList();
        arrayList3.add(new String[]{"", "Награды"});
        for (String str3 : arrayList2) {
            arrayList3.add(new String[]{str3, "Сюжет " + gameOf(str3)});
        }
        for (String[] strArr2 : arrayList3) {
            ArrayList<JSONObject> arrayList4 = new ArrayList();
            int i6 = 0;
            for (int i7 = 0; i7 < optJSONArray.length(); i7++) {
                JSONObject optJSONObject4 = optJSONArray.optJSONObject(i7);
                if ((optJSONObject4.isNull("group") ? "" : optJSONObject4.optString("group", "")).equals(strArr2[0])) {
                    arrayList4.add(optJSONObject4);
                    if (optJSONObject4.optBoolean("done")) {
                        i6++;
                    }
                }
            }
            if (!arrayList4.isEmpty()) {
                LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams3.topMargin = px(12.0f);
                linearLayout.addView(header(strArr2[1], i6 + " из " + arrayList4.size()), layoutParams3);
                SocialViews.Grid grid = new SocialViews.Grid(this.ctx, 74, px(f));
                grid.gap = px(4.0f);
                arrayList4.sort(new Comparator() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda354
                    @Override // java.util.Comparator
                    public final int compare(Object obj, Object obj2) {
                        int compare;
                        compare = Boolean.compare(((JSONObject) obj2).optBoolean("done"), ((JSONObject) obj).optBoolean("done"));
                        return compare;
                    }
                });
                for (final JSONObject jSONObject4 : arrayList4) {
                    SocialViews.Medal medal2 = new SocialViews.Medal(this.ctx, jSONObject4);
                    medal2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda355
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            SocialPage.this.m10803lambda$addAwards$264$rustalkertsSocialPage(jSONObject4, equals, arrayList, view);
                        }
                    });
                    grid.addView(medal2);
                }
                LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams4.setMargins(0, px(6.0f), 0, px(8.0f));
                linearLayout.addView(grid, layoutParams4);
                f = 96.0f;
            }
        }
    }

    /* renamed from: lambda$addAwards$262$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10802lambda$addAwards$262$rustalkertsSocialPage(JSONObject jSONObject, boolean z, List list, View view) {
        medalTap(jSONObject, z, list);
    }

    /* renamed from: lambda$addAwards$264$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10803lambda$addAwards$264$rustalkertsSocialPage(JSONObject jSONObject, boolean z, List list, View view) {
        medalTap(jSONObject, z, list);
    }

    private static String rarePct(double d) {
        return (d < 10.0d ? String.format(SocialViews.RU, "%.1f", Double.valueOf(d)) : String.valueOf(Math.round(d))) + " %";
    }

    private void medalTap(final JSONObject jSONObject, boolean z, final List<String> list) {
        String str;
        String str2;
        String optString = jSONObject.optString("title");
        String optString2 = jSONObject.optString("text");
        if (jSONObject.optBoolean("done")) {
            if (jSONObject.has("rare")) {
                str2 = " · есть у " + rarePct(jSONObject.optDouble("rare")) + " сталкеров";
            } else {
                str2 = "";
            }
            str = " — получена" + str2;
        } else if (jSONObject.optLong("goal") > 1) {
            str = " — " + ShopPage.fmt(jSONObject.optLong("value")) + " из " + ShopPage.fmt(jSONObject.optLong("goal"));
        } else {
            str = " — ещё не получена";
        }
        String str3 = optString + ": " + optString2 + str;
        if (!z && jSONObject.optBoolean("done") && this.dossierClanLeader != null) {
            final String str4 = this.dossierProfile;
            confirm(str3, "В витрину клана", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda106
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11063lambda$medalTap$267$rustalkertsSocialPage(str4, jSONObject);
                }
            });
            return;
        }
        if (!z || !jSONObject.optBoolean("done") || this.me == null) {
            toast(str3, jSONObject.optBoolean("done"));
            return;
        }
        final String optString3 = jSONObject.optString("id");
        final boolean contains = list.contains(optString3);
        if (contains || list.size() < 5) {
            confirm(str3, contains ? "Убрать с витрины" : "На витрину", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda107
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11065lambda$medalTap$269$rustalkertsSocialPage(list, contains, optString3);
                }
            });
        } else {
            toast("На витрине уже пять наград — сначала уберите одну", false);
        }
    }

    /* renamed from: lambda$medalTap$267$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11063lambda$medalTap$267$rustalkertsSocialPage(final String str, final JSONObject jSONObject) {
        call(false, "clan?c=" + this.dossierClanLeader + "&me=" + this.me.optString("id"), null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda364
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m11062lambda$medalTap$266$rustalkertsSocialPage(str, jSONObject, reply);
            }
        });
    }

    /* renamed from: lambda$medalTap$266$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11062lambda$medalTap$266$rustalkertsSocialPage(String str, JSONObject jSONObject, ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            toast(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), false);
            return;
        }
        JSONArray optJSONArray = reply.body.optJSONArray("trophies");
        JSONArray jSONArray = new JSONArray();
        if (optJSONArray != null) {
            for (int i = 0; i < optJSONArray.length(); i++) {
                try {
                    JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                    jSONArray.put(new JSONObject().put("profile", optJSONObject.optString("profile")).put("award", optJSONObject.optString("award")));
                } catch (Exception unused) {
                }
            }
        }
        jSONArray.put(new JSONObject().put("profile", str).put("award", jSONObject.optString("id")));
        call(true, "clan", SocialApi.body("clan", this.dossierClanLeader, "action", "trophies", "trophies", jSONArray), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda391
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply2) {
                SocialPage.this.m11061lambda$medalTap$265$rustalkertsSocialPage(reply2);
            }
        });
    }

    /* renamed from: lambda$medalTap$265$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11061lambda$medalTap$265$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null) {
            toast("Нет связи с сервером", false);
        } else if (reply.ok()) {
            toast("Награда в витрине клана", true);
        } else {
            toast(SocialApi.error(reply), false);
        }
    }

    /* renamed from: lambda$medalTap$269$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11065lambda$medalTap$269$rustalkertsSocialPage(List list, final boolean z, String str) {
        ArrayList arrayList = new ArrayList(list);
        if (z) {
            arrayList.remove(str);
        } else {
            arrayList.add(str);
        }
        call(true, "me", SocialApi.body("showcase", new JSONArray((Collection) arrayList)), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda447
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m11064lambda$medalTap$268$rustalkertsSocialPage(z, reply);
            }
        });
    }

    /* renamed from: lambda$medalTap$268$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11064lambda$medalTap$268$rustalkertsSocialPage(boolean z, ShopApi.Reply reply) {
        if (reply == null) {
            toast("Нет связи с сервером", false);
        } else if (!reply.ok()) {
            toast(SocialApi.error(reply), false);
        } else {
            toast(z ? "Убрано с витрины" : "Закреплено на витрине", true);
            m11234lambda$showTop$290$rustalkertsSocialPage(this.me.optString("id"));
        }
    }

    static String hours(long j) {
        if (j < 3600) {
            return (j / 60) + " мин";
        }
        double d = j / 3600.0d;
        return (d < 10.0d ? String.format(SocialViews.RU, "%.1f", Double.valueOf(d)) : String.valueOf(Math.round(d))) + " ч";
    }

    static String km(long j) {
        if (j < 1000) {
            return j + " м";
        }
        double d = j / 1000.0d;
        return (d < 100.0d ? String.format(SocialViews.RU, "%.1f", Double.valueOf(d)) : ShopPage.fmt(Math.round(d))) + " км";
    }

    static String big(long j) {
        if (j >= 1000000) {
            return String.format(SocialViews.RU, "%.1f млн", Double.valueOf(j / 1000000.0d));
        }
        if (j >= 10000) {
            return Math.round(j / 1000.0d) + " тыс";
        }
        return ShopPage.fmt(j);
    }

    private String topValue(String str, double d) {
        long round;
        round = Math.round(d);
        str.hashCode();
        switch (str) {
            case "xp":
            case "clans":
                return ShopPage.fmt(round) + " опыта";
            case "dist":
                return km(round);
            case "time":
                return hours(round);
            case "money":
                return big(round);
            default:
                return ShopPage.fmt(round);
        }
    }

    private String topKey() {
        return TOPS[this.topIdx][0] + "|" + this.topGame + "|" + this.topPeriod;
    }

    private void buildMpTop(final boolean z) {
        String str;
        FrameLayout panel = panel();
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        TextView text = text("СЕТЕВЫЕ БОИ · РЕЙТИНГ", 17.0f, -1186094, true);
        text.setLetterSpacing(0.16f);
        linearLayout2.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout2.addView(airTab("НЕДЕЛЯ", !z, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda508
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10906lambda$buildMpTop$271$rustalkertsSocialPage();
            }
        }));
        linearLayout2.addView(airTab("ВСЁ ВРЕМЯ", z, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda509
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10908lambda$buildMpTop$273$rustalkertsSocialPage();
            }
        }), lpLeft(12));
        SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "В бой", true);
        plate.textDp = 12.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda510
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10909lambda$buildMpTop$274$rustalkertsSocialPage(view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(110.0f), px(34.0f));
        layoutParams.leftMargin = px(14.0f);
        linearLayout2.addView(plate, layoutParams);
        linearLayout.addView(linearLayout2);
        TextView text2 = text("Очки: убийство +10 · доигранный бой +10 · победа +50 · 2-е и 3-е место +25 и +10. Звания: Новобранец → Боец (300) → Ветеран (1 000) → Мастер (2 500) → Элита (5 000) → Легенда (10 000). Бой даёт и опыт Пути сталкера, лиги и клана; первый бой дня +50 опыта, первая победа дня +100.", 10.5f, -7567756, false);
        text2.setPadding(0, px(4.0f), 0, px(6.0f));
        linearLayout.addView(text2);
        final LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        linearLayout3.addView(empty("Загружаю…"));
        linearLayout.addView(scroll(linearLayout3), new LinearLayout.LayoutParams(-1, 0, 1.0f));
        panel.addView(linearLayout);
        setScreen(panel);
        String str2 = z ? "all" : "week";
        JSONObject jSONObject = this.me;
        if (jSONObject != null) {
            str = "&me=" + jSONObject.optString("id");
        } else {
            str = "";
        }
        call(false, "mp?v=top&p=" + str2 + str, null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda511
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10910lambda$buildMpTop$275$rustalkertsSocialPage(linearLayout3, z, reply);
            }
        });
    }

    /* renamed from: lambda$buildMpTop$270$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10905lambda$buildMpTop$270$rustalkertsSocialPage() {
        buildMpTop(false);
    }

    /* renamed from: lambda$buildMpTop$271$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10906lambda$buildMpTop$271$rustalkertsSocialPage() {
        stackPopCurrent();
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda432
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10905lambda$buildMpTop$270$rustalkertsSocialPage();
            }
        });
    }

    /* renamed from: lambda$buildMpTop$272$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10907lambda$buildMpTop$272$rustalkertsSocialPage() {
        buildMpTop(true);
    }

    /* renamed from: lambda$buildMpTop$273$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10908lambda$buildMpTop$273$rustalkertsSocialPage() {
        stackPopCurrent();
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda189
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10907lambda$buildMpTop$272$rustalkertsSocialPage();
            }
        });
    }

    /* renamed from: lambda$buildMpTop$274$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10909lambda$buildMpTop$274$rustalkertsSocialPage(View view) {
        this.host.openBattles();
    }

    /* renamed from: lambda$buildMpTop$275$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10910lambda$buildMpTop$275$rustalkertsSocialPage(LinearLayout linearLayout, boolean z, ShopApi.Reply reply) {
        linearLayout.removeAllViews();
        if (reply == null || !reply.ok()) {
            linearLayout.addView(empty(reply == null ? "Нет связи с сервером" : "Рейтинг боёв появится с обновлением сервера"));
            return;
        }
        JSONObject optJSONObject = reply.body.optJSONObject("mine");
        if (optJSONObject != null) {
            linearLayout.addView(mpRow(optJSONObject, true));
        }
        JSONArray optJSONArray = reply.body.optJSONArray("list");
        for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
            linearLayout.addView(mpRow(optJSONArray.optJSONObject(i), false));
        }
        if (optJSONArray == null || optJSONArray.length() == 0) {
            linearLayout.addView(empty(z ? "Пока никто не сражался — первый бой выведет в лидеры" : "На этой неделе боёв ещё не было — первый бой выведет в лидеры"));
        }
    }

    private View mpRow(JSONObject jSONObject, boolean z) {
        final JSONObject optJSONObject = jSONObject.optJSONObject("profile");
        MpHq.RankRow rankRow = new MpHq.RankRow(this.ctx, jSONObject, z, -1006284);
        if (optJSONObject != null) {
            rankRow.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda164
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11077lambda$mpRow$277$rustalkertsSocialPage(optJSONObject, view);
                }
            });
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(46.0f));
        layoutParams.topMargin = px(5.0f);
        rankRow.setLayoutParams(layoutParams);
        return rankRow;
    }

    /* renamed from: lambda$mpRow$276$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11076lambda$mpRow$276$rustalkertsSocialPage(JSONObject jSONObject) {
        m11234lambda$showTop$290$rustalkertsSocialPage(jSONObject.optString("id"));
    }

    /* renamed from: lambda$mpRow$277$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11077lambda$mpRow$277$rustalkertsSocialPage(final JSONObject jSONObject, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda338
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11076lambda$mpRow$276$rustalkertsSocialPage(jSONObject);
            }
        });
    }

    private void stackPopCurrent() {
        this.current = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildTop() {
        String[][] strArr;
        this.tab = 2;
        this.tabs.sel = 2;
        this.tabs.invalidate();
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        boolean z = false;
        linearLayout.setOrientation(0);
        FrameLayout panel = panel();
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        this.topTabs.clear();
        SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Сетевые бои", true);
        plate.textDp = 12.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda304
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10920lambda$buildTop$279$rustalkertsSocialPage(view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(36.0f));
        layoutParams.bottomMargin = px(6.0f);
        linearLayout2.addView(plate, layoutParams);
        JSONObject jSONObject = this.zone;
        JSONObject optJSONObject = jSONObject == null ? null : jSONObject.optJSONObject("legendDay");
        if (optJSONObject != null && optJSONObject.optJSONArray("slots") != null && optJSONObject.optJSONArray("slots").length() > 0) {
            SocialViews.Plate plate2 = new SocialViews.Plate(this.ctx, "Легенды", true);
            plate2.textDp = 12.0f;
            plate2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda305
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10921lambda$buildTop$280$rustalkertsSocialPage(view);
                }
            });
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, px(36.0f));
            layoutParams2.bottomMargin = px(6.0f);
            linearLayout2.addView(plate2, layoutParams2);
        }
        if (this.me != null) {
            SocialViews.Plate plate3 = new SocialViews.Plate(this.ctx, "Лига у костра", true);
            plate3.textDp = 12.0f;
            plate3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda306
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10922lambda$buildTop$281$rustalkertsSocialPage(view);
                }
            });
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, px(36.0f));
            layoutParams3.bottomMargin = px(6.0f);
            linearLayout2.addView(plate3, layoutParams3);
            SocialViews.Plate plate4 = new SocialViews.Plate(this.ctx, "Призы недели", true);
            plate4.textDp = 12.0f;
            plate4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda307
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10923lambda$buildTop$282$rustalkertsSocialPage(view);
                }
            });
            LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, px(36.0f));
            layoutParams4.bottomMargin = px(6.0f);
            linearLayout2.addView(plate4, layoutParams4);
        }
        final int i = 0;
        while (true) {
            strArr = TOPS;
            if (i >= strArr.length) {
                break;
            }
            String[] strArr2 = strArr[i];
            TopTab topTab = new TopTab(strArr2[1], strArr2[2], i == this.topIdx);
            topTab.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda308
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10924lambda$buildTop$283$rustalkertsSocialPage(i, view);
                }
            });
            this.topTabs.add(topTab);
            LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, px(34.0f));
            layoutParams5.bottomMargin = px(2.0f);
            linearLayout2.addView(topTab, layoutParams5);
            i++;
        }
        panel.addView(scroll(linearLayout2));
        linearLayout.addView(panel, new LinearLayout.LayoutParams(px(176.0f), -1));
        FrameLayout panel2 = panel();
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        TextView text = text(strArr[this.topIdx][1].toUpperCase(SocialViews.RU), 17.0f, -1186094, true);
        this.topTitle = text;
        text.setLetterSpacing(0.16f);
        this.topTitle.setSingleLine(true);
        this.topTitle.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout4.addView(this.topTitle, new LinearLayout.LayoutParams(0, -2, 1.0f));
        final String[][] strArr3 = {new String[]{"all", "Все"}, new String[]{"cop", "Зов"}, new String[]{"soc", "Тень"}, new String[]{"cs", "Небо"}, new String[]{"anomaly", "Аномалия"}, new String[]{"ns", "Солянка"}, new String[]{"ts", "True Stalker"}};
        this.topGameChips.clear();
        int i2 = 0;
        while (i2 < TAB_COOP) {
            final String[] strArr4 = strArr3[i2];
            boolean z2 = z;
            TextView chip = chip(strArr4[1], this.topGame.equals(strArr4[z2 ? 1 : 0]), null);
            chip.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda309
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10925lambda$buildTop$284$rustalkertsSocialPage(strArr4, strArr3, view);
                }
            });
            this.topGameChips.add(chip);
            linearLayout4.addView(chip);
            i2++;
            z = z2 ? 1 : 0;
        }
        boolean z3 = z;
        linearLayout4.addView(new View(this.ctx), new LinearLayout.LayoutParams(px(10.0f), 1));
        this.topWeekChips.clear();
        final String[][] strArr5 = {new String[]{"all", "Всё время"}, new String[]{"week", "Неделя"}, new String[]{"season", "Сезон"}};
        for (int i3 = z3 ? 1 : 0; i3 < 3; i3++) {
            final String[] strArr6 = strArr5[i3];
            TextView chip2 = chip(strArr6[1], this.topPeriod.equals(strArr6[z3 ? 1 : 0]), null);
            chip2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda310
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10926lambda$buildTop$285$rustalkertsSocialPage(strArr6, strArr5, view);
                }
            });
            this.topWeekChips.add(chip2);
            linearLayout4.addView(chip2);
        }
        linearLayout3.addView(linearLayout4);
        this.topBody = new FrameLayout(this.ctx);
        LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, z3 ? 1 : 0, 1.0f);
        layoutParams6.topMargin = px(6.0f);
        linearLayout3.addView(this.topBody, layoutParams6);
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        this.topMine = linearLayout5;
        linearLayout5.setOrientation(z3 ? 1 : 0);
        this.topMine.setGravity(16);
        HubViews.Panel panel3 = new HubViews.Panel(this.ctx, z3, -535094762, -401468912);
        panel3.tint(821077300);
        this.topMine.setBackground(panel3);
        this.topMine.setPadding(px(14.0f), px(4.0f), px(14.0f), px(4.0f));
        TextView text2 = text("—", 20.0f, -13702, true);
        this.topMineP = text2;
        this.topMine.addView(text2, new LinearLayout.LayoutParams(px(64.0f), -2));
        TextView text3 = text("", 14.0f, -1186094, true);
        this.topMineW = text3;
        this.topMine.addView(text3, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView text4 = text("", 13.0f, -7567756, true);
        this.topMineV = text4;
        this.topMine.addView(text4);
        LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, px(46.0f));
        layoutParams7.topMargin = px(5.0f);
        if (this.me != null) {
            linearLayout3.addView(this.topMine, layoutParams7);
        }
        panel2.addView(linearLayout3);
        LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(0, -1, 1.0f);
        layoutParams8.leftMargin = px(6.0f);
        linearLayout.addView(panel2, layoutParams8);
        setScreen(linearLayout);
        loadTop();
    }

    /* renamed from: lambda$buildTop$278$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10919lambda$buildTop$278$rustalkertsSocialPage() {
        buildMpTop(false);
    }

    /* renamed from: lambda$buildTop$279$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10920lambda$buildTop$279$rustalkertsSocialPage(View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda314
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10919lambda$buildTop$278$rustalkertsSocialPage();
            }
        });
    }

    /* renamed from: lambda$buildTop$280$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10921lambda$buildTop$280$rustalkertsSocialPage(View view) {
        go(this.legendsScreen);
    }

    /* renamed from: lambda$buildTop$281$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10922lambda$buildTop$281$rustalkertsSocialPage(View view) {
        go(this.leagueScreen);
    }

    /* renamed from: lambda$buildTop$282$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10923lambda$buildTop$282$rustalkertsSocialPage(View view) {
        go(this.prizeScreen);
    }

    /* renamed from: lambda$buildTop$283$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10924lambda$buildTop$283$rustalkertsSocialPage(int i, View view) {
        if (this.topIdx == i) {
            return;
        }
        this.topIdx = i;
        int i2 = 0;
        while (true) {
            boolean z = true;
            if (i2 >= this.topTabs.size()) {
                this.topTitle.setText(TOPS[i][1].toUpperCase(SocialViews.RU));
                loadTop();
                return;
            } else {
                TopTab topTab = this.topTabs.get(i2);
                if (i2 != i) {
                    z = false;
                }
                topTab.setSel(z);
                i2++;
            }
        }
    }

    /* renamed from: lambda$buildTop$284$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10925lambda$buildTop$284$rustalkertsSocialPage(String[] strArr, String[][] strArr2, View view) {
        if (this.topGame.equals(strArr[0])) {
            return;
        }
        this.topGame = strArr[0];
        for (int i = 0; i < strArr2.length; i++) {
            restyleChip(this.topGameChips.get(i), strArr2[i][0].equals(this.topGame));
        }
        loadTop();
    }

    /* renamed from: lambda$buildTop$285$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10926lambda$buildTop$285$rustalkertsSocialPage(String[] strArr, String[][] strArr2, View view) {
        if (this.topPeriod.equals(strArr[0])) {
            return;
        }
        this.topPeriod = strArr[0];
        for (int i = 0; i < strArr2.length; i++) {
            restyleChip(this.topWeekChips.get(i), strArr2[i][0].equals(this.topPeriod));
        }
        loadTop();
    }

    private String notRankedText() {
        return this.localMods == 1 ? "игра с модами в рейтинг не идёт — только оригинальная" : "пока не в рейтинге — играйте!";
    }

    private void checkLocalMods() {
        if (this.localMods >= 0) {
            return;
        }
        this.localMods = 0;
        new Thread(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda365
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10948lambda$checkLocalMods$287$rustalkertsSocialPage();
            }
        }, "mods-check").start();
    }

    /* renamed from: lambda$checkLocalMods$287$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10948lambda$checkLocalMods$287$rustalkertsSocialPage() {
        File shopDir = this.host.shopDir();
        File parentFile = (shopDir == null || shopDir.getParentFile() == null || shopDir.getParentFile().getParentFile() == null) ? null : shopDir.getParentFile().getParentFile().getParentFile();
        int i = (parentFile == null || !CrashReporter.hasMods(this.ctx, parentFile)) ? 0 : 1;
        this.localMods = i;
        if (i != 0) {
            new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda77
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m10947lambda$checkLocalMods$286$rustalkertsSocialPage();
                }
            });
        }
    }

    /* renamed from: lambda$checkLocalMods$286$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10947lambda$checkLocalMods$286$rustalkertsSocialPage() {
        TextView textView = this.topMineV;
        if (textView == null || !"пока не в рейтинге — играйте!".contentEquals(textView.getText())) {
            return;
        }
        this.topMineV.setText(notRankedText());
    }

    private void loadTop() {
        String str;
        checkLocalMods();
        final String str2 = topKey();
        final String str3 = TOPS[this.topIdx][0];
        final JSONObject jSONObject = this.topCache.get(str2);
        if (jSONObject != null) {
            showTop(jSONObject, str3);
        } else if (this.topBody.getChildCount() == 0) {
            TextView text = text("Считаю рейтинги…", 13.0f, -7567756, false);
            text.setGravity(17);
            this.topBody.addView(text, new FrameLayout.LayoutParams(-1, -1));
        } else {
            this.topBody.getChildAt(r0.getChildCount() - 1).animate().alpha(0.35f).setDuration(150L).start();
        }
        final int i = this.topSeq + 1;
        this.topSeq = i;
        String str4 = this.topGame;
        String str5 = this.topPeriod;
        JSONObject jSONObject2 = this.me;
        if (jSONObject2 != null) {
            str = "&me=" + jSONObject2.optString("id");
        } else {
            str = "";
        }
        call(false, "top?by=" + str3 + "&g=" + str4 + "&p=" + str5 + str, null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda190
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m11055lambda$loadTop$288$rustalkertsSocialPage(i, jSONObject, str2, str3, reply);
            }
        });
    }

    /* renamed from: lambda$loadTop$288$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11055lambda$loadTop$288$rustalkertsSocialPage(int i, JSONObject jSONObject, String str, String str2, ShopApi.Reply reply) {
        if (i != this.topSeq) {
            return;
        }
        boolean z = false;
        if (reply == null || !reply.ok()) {
            if (jSONObject == null) {
                toast(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), false);
                return;
            }
            return;
        }
        if (jSONObject != null && jSONObject.toString().equals(reply.body.toString())) {
            z = true;
        }
        this.topCache.put(str, reply.body);
        if (z) {
            return;
        }
        showTop(reply.body, str2);
    }

    private void showTop(JSONObject jSONObject, String str) {
        String str2;
        int i;
        int i2;
        final boolean equals = "clans".equals(str);
        JSONArray optJSONArray = jSONObject.optJSONArray("list");
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        if (optJSONArray == null || optJSONArray.length() == 0) {
            if (equals) {
                str2 = "Кланы пока не набрали опыта. Играйте — каждый бой бойца идёт в копилку клана";
            } else {
                str2 = "Здесь пока пусто. Играйте с этого телефона — отчёты игр сами попадут в рейтинг";
            }
            i = -7567756;
            TextView text = text(str2, 13.0f, -7567756, false);
            text.setGravity(17);
            text.setPadding(px(20.0f), px(40.0f), px(20.0f), px(20.0f));
            linearLayout.addView(text);
        } else {
            SocialViews.Podium podium = new SocialViews.Podium(this.ctx);
            podium.clans = equals;
            final ArrayList arrayList = new ArrayList();
            int i3 = 0;
            while (true) {
                if (i3 >= Math.min(3, optJSONArray.length())) {
                    break;
                }
                JSONObject optJSONObject = optJSONArray.optJSONObject(i3);
                podium.top[i3] = equals ? optJSONObject.optJSONObject("clan") : optJSONObject.optJSONObject("profile");
                podium.values[i3] = topValue(str, optJSONObject.optDouble("v"));
                arrayList.add(podium.top[i3].optString("id"));
                i3++;
            }
            podium.tap = new SocialViews.Podium.Tap() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda331
                @Override // ru.stalker.ts.SocialViews.Podium.Tap
                public final void on(int i4) {
                    SocialPage.this.m11235lambda$showTop$291$rustalkertsSocialPage(arrayList, equals, i4);
                }
            };
            int height = this.topBody.getHeight();
            linearLayout.addView(podium, new LinearLayout.LayoutParams(-1, (height <= 0 || optJSONArray.length() <= 3) ? px(236.0f) : Math.max(px(150.0f), Math.min(px(236.0f), height - px(62.0f)))));
            for (i2 = 3; i2 < optJSONArray.length(); i2++) {
                linearLayout.addView(topRow(optJSONArray.optJSONObject(i2), str, equals, false), rowLp());
            }
            i = -7567756;
        }
        ScrollView scroll = scroll(linearLayout);
        for (int i4 = 0; i4 < this.topBody.getChildCount(); i4++) {
            final View childAt = this.topBody.getChildAt(i4);
            childAt.animate().cancel();
            childAt.animate().alpha(0.0f).setDuration(140L).withEndAction(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda332
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11236lambda$showTop$292$rustalkertsSocialPage(childAt);
                }
            }).start();
        }
        scroll.setAlpha(0.0f);
        scroll.setTranslationY(px(10.0f));
        this.topBody.addView(scroll, new FrameLayout.LayoutParams(-1, -1));
        scroll.animate().alpha(1.0f).translationY(0.0f).setDuration(240L).setStartDelay(60L).setInterpolator(new DecelerateInterpolator(1.6f)).start();
        JSONObject optJSONObject2 = jSONObject.optJSONObject("me");
        if (this.me != null) {
            int optInt = optJSONObject2 != null ? optJSONObject2.optInt("place") : 0;
            this.topMineP.setText(optInt > 0 ? "#" + optInt : "—");
            this.topMineW.setText(equals ? this.me.optJSONObject("clan") != null ? "Ваш клан" : "Вы не в клане" : "Вы · " + this.me.optString("nick"));
            this.topMineV.setText(optInt > 0 ? topValue(str, optJSONObject2.optDouble("v")) : notRankedText());
            this.topMineV.setTextColor(optInt > 0 ? -13702 : i);
            this.topMine.setAlpha(0.6f);
            this.topMine.animate().alpha(1.0f).setDuration(220L).start();
        }
    }

    /* renamed from: lambda$showTop$291$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11235lambda$showTop$291$rustalkertsSocialPage(List list, boolean z, int i) {
        final String str = (String) list.get(i);
        if (z) {
            go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda373
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11233lambda$showTop$289$rustalkertsSocialPage(str);
                }
            });
        } else {
            go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda374
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11234lambda$showTop$290$rustalkertsSocialPage(str);
                }
            });
        }
    }

    /* renamed from: lambda$showTop$292$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11236lambda$showTop$292$rustalkertsSocialPage(View view) {
        this.topBody.removeView(view);
    }

    private View topRow(JSONObject jSONObject, String str, final boolean z, boolean z2) {
        final String str2;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setBackground(new HubViews.Panel(this.ctx, false, -535094762, -401468912));
        linearLayout.setPadding(px(12.0f), px(4.0f), px(14.0f), px(4.0f));
        linearLayout.addView(text("#" + jSONObject.optInt("place"), 15.0f, -7567756, true), new LinearLayout.LayoutParams(px(46.0f), -2));
        if (z) {
            JSONObject optJSONObject = jSONObject.optJSONObject("clan");
            str2 = optJSONObject.optString("id");
            linearLayout.addView(new SocialViews.Hex(this.ctx, optJSONObject.optInt("emblem"), optJSONObject.optInt("color")), new LinearLayout.LayoutParams(px(36.0f), px(42.0f)));
            LinearLayout linearLayout2 = new LinearLayout(this.ctx);
            linearLayout2.setOrientation(1);
            linearLayout2.addView(text("[" + optJSONObject.optString("tag") + "] " + optJSONObject.optString("name"), 14.0f, -1186094, true));
            linearLayout2.addView(text(optJSONObject.optString("rank", "Отряд") + " · ур. " + optJSONObject.optInt("level", 1) + " · " + optJSONObject.optInt("members") + " " + SocialViews.plural((long) optJSONObject.optInt("members"), "боец", "бойца", "бойцов"), 11.0f, -7567756, false));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams.leftMargin = px(10.0f);
            linearLayout.addView(linearLayout2, layoutParams);
        } else {
            JSONObject optJSONObject2 = jSONObject.optJSONObject("profile");
            String optString = optJSONObject2.optString("id");
            SocialViews.Avatar avatarOf = SocialViews.avatarOf(this.ctx, 0, optJSONObject2);
            avatarOf.state = SocialViews.stateOf(optJSONObject2);
            linearLayout.addView(avatarOf, new LinearLayout.LayoutParams(px(38.0f), px(38.0f)));
            LinearLayout linearLayout3 = new LinearLayout(this.ctx);
            linearLayout3.setOrientation(1);
            LinearLayout linearLayout4 = new LinearLayout(this.ctx);
            linearLayout4.setOrientation(0);
            linearLayout4.setGravity(16);
            linearLayout4.addView(text(optJSONObject2.optString("nick"), 14.0f, -1186094, true));
            JSONObject optJSONObject3 = optJSONObject2.optJSONObject("clan");
            if (optJSONObject3 != null) {
                linearLayout4.addView(tag(optJSONObject3.optString("tag"), SocialArt.clanColor(optJSONObject3.optInt("color"))), lpLeft(5));
            }
            linearLayout4.addView(new SocialViews.LevelChip(this.ctx, Math.max(1, optJSONObject2.optInt("level", 1))), lpLeft(5));
            linearLayout3.addView(linearLayout4);
            int factionIdx = SocialArt.factionIdx(optJSONObject2.optString("faction"));
            linearLayout3.addView(text(SocialArt.FACTION_NAMES[factionIdx] + " · " + SocialArt.RANK_NAMES[SocialArt.rankIdx(Math.max(1, optJSONObject2.optInt("level", 1)))], 11.0f, SocialArt.FACTION_COLORS[factionIdx], false));
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams2.leftMargin = px(10.0f);
            linearLayout.addView(linearLayout3, layoutParams2);
            str2 = optString;
        }
        linearLayout.addView(text(topValue(str, jSONObject.optDouble("v")), 15.0f, -13702, true));
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda377
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11247lambda$topRow$294$rustalkertsSocialPage(z, str2, view);
            }
        });
        pressable(linearLayout);
        return linearLayout;
    }

    /* renamed from: lambda$topRow$293$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11246lambda$topRow$293$rustalkertsSocialPage(boolean z, String str) {
        if (z) {
            m11248lambda$warCard$420$rustalkertsSocialPage(str);
        } else {
            m11234lambda$showTop$290$rustalkertsSocialPage(str);
        }
    }

    /* renamed from: lambda$topRow$294$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11247lambda$topRow$294$rustalkertsSocialPage(final boolean z, final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda78
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11246lambda$topRow$293$rustalkertsSocialPage(z, str);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class TopTab extends View {
        final Bitmap icon;
        private final Paint p;
        private final RectF r;
        boolean sel;
        private float selT;
        final String title;
        private final TextPaint tp;

        TopTab(String str, String str2, boolean z) {
            super(SocialPage.this.ctx);
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.title = str;
            boolean isEmpty = str2.isEmpty();
            Context context = SocialPage.this.ctx;
            this.icon = isEmpty ? SocialArt.bmp(context, ru.stalker.soc.R.drawable.ts__sc_ti_clan) : SocialArt.stat(context, str2);
            this.sel = z;
            this.selT = z ? 1.0f : 0.0f;
            setClickable(true);
        }

        void setSel(boolean z) {
            if (this.sel == z) {
                return;
            }
            this.sel = z;
            ValueAnimator ofFloat = ValueAnimator.ofFloat(this.selT, z ? 1.0f : 0.0f);
            ofFloat.setDuration(200L);
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.ts.SocialPage$TopTab$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    SocialPage.TopTab.this.m11270lambda$setSel$0$rustalkertsSocialPage$TopTab(valueAnimator);
                }
            });
            ofFloat.start();
        }

        /* renamed from: lambda$setSel$0$ru-stalker-ts-SocialPage$TopTab, reason: not valid java name */
        /* synthetic */ void m11270lambda$setSel$0$rustalkertsSocialPage$TopTab(ValueAnimator valueAnimator) {
            this.selT = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            float width = getWidth();
            float height = getHeight();
            if (this.selT > 0.0f) {
                this.p.setShader(new LinearGradient(0.0f, 0.0f, width, 0.0f, (Math.round(this.selT * 64.0f) << 24) | 15770932, 15770932, Shader.TileMode.CLAMP));
                canvas.drawRect(0.0f, 0.0f, width, height, this.p);
                f = height;
                this.p.setShader(null);
                this.p.setColor(-1006284);
                this.p.setAlpha(Math.round(this.selT * 255.0f));
                canvas.drawRect(0.0f, SocialPage.this.px(5.0f), SocialPage.this.px(3.0f), f - SocialPage.this.px(5.0f), this.p);
                this.p.setAlpha(255);
            } else {
                f = height;
            }
            float px = SocialPage.this.px(16.0f);
            float f2 = f / 2.0f;
            float f3 = px / 2.0f;
            this.r.set(SocialPage.this.px(12.0f), f2 - f3, SocialPage.this.px(12.0f) + px, f3 + f2);
            this.p.setColor(-1);
            Bitmap bitmap = this.icon;
            if (bitmap != null) {
                SocialArt.tinted(canvas, bitmap, this.r, SocialPage.mix(-7370122, -1006284, this.selT), this.p);
            }
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextSize(SocialPage.this.px(13.0f));
            this.tp.setColor(SocialPage.mix(-5856626, -1186094, this.selT));
            canvas.drawText(this.title, SocialPage.this.px(38.0f), f2 - ((this.tp.descent() + this.tp.ascent()) / 2.0f), this.tp);
        }
    }

    private void loadContractsBadge() {
        JSONObject jSONObject = this.me;
        if (jSONObject == null) {
            return;
        }
        final String str = "contracts?g=ts&id=" + jSONObject.optString("id");
        this.io.execute(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda392
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11037lambda$loadContractsBadge$296$rustalkertsSocialPage(str);
            }
        });
    }

    /* renamed from: lambda$loadContractsBadge$296$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11037lambda$loadContractsBadge$296$rustalkertsSocialPage(String str) {
        final ShopApi.Reply reply;
        try {
            reply = SocialApi.get(str);
        } catch (Exception unused) {
            reply = null;
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda516
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11036lambda$loadContractsBadge$295$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$loadContractsBadge$295$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11036lambda$loadContractsBadge$295$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            return;
        }
        this.hubCon = reply.body;
        setContractsBadge(reply.body.optInt("claimable"));
        if (this.current != this.hubScreen || this.zone == null) {
            return;
        }
        renderHub();
    }

    private void setContractsBadge(int i) {
        this.badgeContracts = i;
        this.tabs.badges[TAB_CONTRACTS] = i;
        this.tabs.invalidate();
        this.top.invalidate();
        this.host.badge(this.badgeFriends + this.badgeGifts + clanBadge() + this.badgeContracts + chatBadge());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildContracts() {
        String str;
        this.tab = TAB_CONTRACTS;
        this.tabs.sel = TAB_CONTRACTS;
        this.tabs.invalidate();
        JSONObject jSONObject = this.conData;
        if (jSONObject == null || !this.conGame.equals(jSONObject.optString("game"))) {
            setLoading("Принимаю заказы по рации…");
        } else {
            renderContracts();
        }
        String str2 = this.conGame;
        JSONObject jSONObject2 = this.me;
        if (jSONObject2 != null) {
            str = "&id=" + jSONObject2.optString("id");
        } else {
            str = "";
        }
        call(false, "contracts?g=" + str2 + str, null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda506
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10858lambda$buildContracts$297$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$buildContracts$297$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10858lambda$buildContracts$297$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            if (this.conData == null) {
                setError(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), new SocialPage$$ExternalSyntheticLambda253(this));
            }
        } else {
            this.conData = reply.body;
            if ("ts".equals(this.conGame) && this.me != null) {
                setContractsBadge(reply.body.optInt("claimable"));
            }
            renderContracts();
        }
    }

    private static String until(long j) {
        if (j >= 172800) {
            return (j / 86400) + " дн.";
        }
        if (j >= 3600) {
            return (j / 3600) + " ч " + ((j % 3600) / 60) + " мин";
        }
        return Math.max(1L, j / 60) + " мин";
    }

    private void renderContracts() {
        SocialPage socialPage;
        JSONObject jSONObject = this.conData;
        if (jSONObject == null) {
            return;
        }
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.addView(rationCard(jSONObject), new LinearLayout.LayoutParams(-1, px(126.0f)));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams.topMargin = px(6.0f);
        linearLayout2.addView(seasonCard(jSONObject), layoutParams);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(px(262.0f), -1));
        FrameLayout panel = panel();
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        TextView text = text("КОНТРАКТЫ ЗОНЫ", 17.0f, -1186094, true);
        text.setLetterSpacing(0.16f);
        linearLayout4.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout4.addView(chip("Зов", "cop".equals(this.conGame), new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda218
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11139lambda$renderContracts$298$rustalkertsSocialPage();
            }
        }));
        linearLayout4.addView(chip("Тень", "soc".equals(this.conGame), new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda219
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11140lambda$renderContracts$299$rustalkertsSocialPage();
            }
        }));
        linearLayout4.addView(chip("Небо", "cs".equals(this.conGame), new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda220
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11141lambda$renderContracts$300$rustalkertsSocialPage();
            }
        }));
        linearLayout4.addView(chip("Аномалия", "anomaly".equals(this.conGame), new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda221
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11142lambda$renderContracts$301$rustalkertsSocialPage();
            }
        }));
        linearLayout4.addView(chip("Солянка", "ns".equals(this.conGame), new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda222
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11143lambda$renderContracts$302$rustalkertsSocialPage();
            }
        }));
        linearLayout4.addView(chip("True Stalker", "ts".equals(this.conGame), new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda223
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11144lambda$renderContracts$303$rustalkertsSocialPage();
            }
        }));
        linearLayout3.addView(linearLayout4);
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        linearLayout5.setOrientation(1);
        JSONObject optJSONObject = jSONObject.optJSONObject("bonus");
        addContractGroup(linearLayout5, "Контракты дня", "обновятся через " + until(jSONObject.optLong("dayLeft")), jSONObject.optJSONArray("daily"), "Закройте все три — ещё +" + (optJSONObject == null ? 200 : optJSONObject.optInt("d")) + " опыта", true);
        addContractGroup(linearLayout5, "Контракты недели", "до конца недели " + until(jSONObject.optLong("weekLeft")), jSONObject.optJSONArray("weekly"), "Все три за неделю — ещё +" + (optJSONObject == null ? 800 : optJSONObject.optInt("w")) + " опыта и медаль «Неделя без промаха»", false);
        JSONArray optJSONArray = jSONObject.optJSONArray("late");
        if (optJSONArray == null || optJSONArray.length() <= 0) {
            socialPage = this;
        } else {
            SocialPage socialPage2 = this;
            socialPage2.addContractGroup(linearLayout5, "Не забрали награду", "вчера и на прошлой неделе", optJSONArray, null, false);
            socialPage = socialPage2;
        }
        TextView text2 = socialPage.text("Контракты засчитываются сами, пока вы играете в «" + gameName(socialPage.conGame) + "» с этого телефона. Награду — опыт для звания, рейтинга и сезона — забирайте здесь." + (socialPage.localMods == 1 ? "\n\nСейчас игра на этом телефоне с модами — контракты, как и рейтинг, не засчитываются. Уберите моды из папки игры, и прогресс пойдёт." : ""), 11.5f, socialPage.localMods == 1 ? -1006284 : -7567756, false);
        text2.setPadding(0, socialPage.px(8.0f), 0, socialPage.px(4.0f));
        linearLayout5.addView(text2);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams2.topMargin = socialPage.px(4.0f);
        linearLayout3.addView(socialPage.scroll(linearLayout5), layoutParams2);
        panel.addView(linearLayout3);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -1, 1.0f);
        layoutParams3.leftMargin = socialPage.px(6.0f);
        linearLayout.addView(panel, layoutParams3);
        socialPage.setScreen(linearLayout);
    }

    /* renamed from: lambda$renderContracts$298$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11139lambda$renderContracts$298$rustalkertsSocialPage() {
        if ("cop".equals(this.conGame)) {
            return;
        }
        this.conGame = "cop";
        buildContracts();
    }

    /* renamed from: lambda$renderContracts$299$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11140lambda$renderContracts$299$rustalkertsSocialPage() {
        if ("soc".equals(this.conGame)) {
            return;
        }
        this.conGame = "soc";
        buildContracts();
    }

    /* renamed from: lambda$renderContracts$300$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11141lambda$renderContracts$300$rustalkertsSocialPage() {
        if ("cs".equals(this.conGame)) {
            return;
        }
        this.conGame = "cs";
        buildContracts();
    }

    /* renamed from: lambda$renderContracts$301$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11142lambda$renderContracts$301$rustalkertsSocialPage() {
        if ("anomaly".equals(this.conGame)) {
            return;
        }
        this.conGame = "anomaly";
        buildContracts();
    }

    /* renamed from: lambda$renderContracts$302$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11143lambda$renderContracts$302$rustalkertsSocialPage() {
        if ("ns".equals(this.conGame)) {
            return;
        }
        this.conGame = "ns";
        buildContracts();
    }

    /* renamed from: lambda$renderContracts$303$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11144lambda$renderContracts$303$rustalkertsSocialPage() {
        if ("ts".equals(this.conGame)) {
            return;
        }
        this.conGame = "ts";
        buildContracts();
    }

    private void addContractGroup(LinearLayout linearLayout, String str, String str2, JSONArray jSONArray, String str3, boolean z) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = z ? px(6.0f) : px(12.0f);
        linearLayout.addView(header(str, str2), layoutParams);
        if (str3 != null) {
            TextView text = text(str3, 11.5f, -1006284, false);
            text.setPadding(0, px(2.0f), 0, 0);
            linearLayout.addView(text);
        }
        SocialViews.Grid grid = new SocialViews.Grid(this.ctx, SIDE_W, px(84.0f));
        grid.gap = px(6.0f);
        if (jSONArray != null) {
            for (int i = 0; i < jSONArray.length(); i++) {
                grid.addView(contractCard(jSONArray.optJSONObject(i)));
            }
        }
        linearLayout.addView(grid, gridLp());
    }

    private View contractCard(final JSONObject jSONObject) {
        final SocialViews.ContractCard contractCard = new SocialViews.ContractCard(this.ctx, jSONObject);
        contractCard.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda210
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10963lambda$contractCard$306$rustalkertsSocialPage(jSONObject, contractCard, view);
            }
        });
        return contractCard;
    }

    /* renamed from: lambda$contractCard$306$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10963lambda$contractCard$306$rustalkertsSocialPage(JSONObject jSONObject, final SocialViews.ContractCard contractCard, View view) {
        if (jSONObject.optBoolean("claimed")) {
            toast("Награда получена: +" + jSONObject.optInt("xp") + " опыта", true);
            return;
        }
        if (!contractCard.claimable()) {
            toast("Выполняется в игре: " + jSONObject.optString("title") + " — сейчас " + jSONObject.optLong("value") + " из " + jSONObject.optLong("goal"), false);
            return;
        }
        if (this.me == null) {
            toast("Сначала создайте сталкера", false);
            go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda517
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m10961lambda$contractCard$304$rustalkertsSocialPage();
                }
            });
        } else {
            if (contractCard.busy) {
                return;
            }
            contractCard.busy = true;
            contractCard.invalidate();
            call(true, "contracts", SocialApi.body("action", "claim", "g", this.conGame, "period", jSONObject.optString("period"), "cid", jSONObject.optString("cid")), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda518
                @Override // ru.stalker.ts.SocialPage.Reply
                public final void done(ShopApi.Reply reply) {
                    SocialPage.this.m10962lambda$contractCard$305$rustalkertsSocialPage(contractCard, reply);
                }
            });
        }
    }

    /* renamed from: lambda$contractCard$304$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10961lambda$contractCard$304$rustalkertsSocialPage() {
        buildEditor(true);
    }

    /* renamed from: lambda$contractCard$305$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10962lambda$contractCard$305$rustalkertsSocialPage(SocialViews.ContractCard contractCard, ShopApi.Reply reply) {
        String str;
        contractCard.busy = false;
        contractCard.invalidate();
        if (reply == null) {
            toast("Нет связи с сервером", false);
            return;
        }
        if (!reply.ok()) {
            toast(SocialApi.error(reply), false);
            return;
        }
        int optInt = reply.body.optInt("bonus");
        int optInt2 = reply.body.optInt("xp");
        if (optInt > 0) {
            str = " и бонус +" + optInt + " за все три!";
        } else {
            str = "";
        }
        toast("+" + optInt2 + " опыта" + str, true);
        JSONObject optJSONObject = reply.body.optJSONObject("view");
        this.conData = optJSONObject;
        if (optJSONObject != null && "ts".equals(this.conGame)) {
            setContractsBadge(this.conData.optInt("claimable"));
        }
        loadMe(true);
        renderContracts();
    }

    private View rationCard(JSONObject jSONObject) {
        String str;
        String sb;
        FrameLayout panel = panel();
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.addView(new View(this.ctx) { // from class: ru.stalker.ts.SocialPage.21
            private final Paint pp = new Paint(3);
            private final RectF rr = new RectF();

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                this.rr.set(0.0f, 0.0f, getWidth(), getHeight());
                SocialArt.fit(canvas, SocialArt.res(SocialPage.this.ctx, "sc_ration"), this.rr, this.pp);
            }
        }, new LinearLayout.LayoutParams(px(74.0f), px(74.0f)));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        boolean z = true;
        linearLayout2.setOrientation(1);
        JSONObject optJSONObject = jSONObject.optJSONObject("streak");
        int optInt = optJSONObject == null ? 0 : optJSONObject.optInt("days");
        final boolean z2 = optJSONObject != null && optJSONObject.optBoolean("claimedToday");
        final int optInt2 = optJSONObject == null ? 30 : optJSONObject.optInt("next");
        TextView text = text("ПАЁК ДНЯ", 13.0f, -1006284, true);
        text.setLetterSpacing(0.2f);
        linearLayout2.addView(text);
        if (optInt > 0) {
            str = "Серия: " + optInt + " " + SocialViews.plural(optInt, "день", "дня", "дней") + " подряд";
        } else {
            str = "Заходите каждый день — паёк растёт";
        }
        linearLayout2.addView(text(str, 11.5f, -3159884, false));
        SocialViews.Pips pips = new SocialViews.Pips(this.ctx);
        pips.days = optInt;
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(150.0f), px(14.0f));
        layoutParams.topMargin = px(5.0f);
        linearLayout2.addView(pips, layoutParams);
        Context context = this.ctx;
        if (this.me == null) {
            sb = "Создать сталкера";
        } else {
            StringBuilder sb2 = z2 ? new StringBuilder("Завтра +") : new StringBuilder("Забрать +");
            sb2.append(optInt2);
            sb = sb2.toString();
        }
        if (this.me != null && z2) {
            z = false;
        }
        SocialViews.Plate plate = new SocialViews.Plate(context, sb, z);
        plate.textDp = 13.0f;
        if (z2) {
            plate.setAlpha(0.55f);
        }
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda337
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11117lambda$rationCard$309$rustalkertsSocialPage(z2, optInt2, view);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, px(38.0f));
        layoutParams2.topMargin = px(6.0f);
        linearLayout2.addView(plate, layoutParams2);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams3.leftMargin = px(8.0f);
        linearLayout.addView(linearLayout2, layoutParams3);
        panel.addView(linearLayout);
        return panel;
    }

    /* renamed from: lambda$rationCard$307$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11115lambda$rationCard$307$rustalkertsSocialPage() {
        buildEditor(true);
    }

    /* renamed from: lambda$rationCard$309$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11117lambda$rationCard$309$rustalkertsSocialPage(boolean z, int i, View view) {
        if (this.me == null) {
            go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda437
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11115lambda$rationCard$307$rustalkertsSocialPage();
                }
            });
            return;
        }
        if (z) {
            toast("Паёк на сегодня получен. Завтра будет +" + i + " опыта", false);
            return;
        }
        call(true, "contracts", SocialApi.body("action", "ration", "g", this.conGame), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda438
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m11116lambda$rationCard$308$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$rationCard$308$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11116lambda$rationCard$308$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null) {
            toast("Нет связи с сервером", false);
            return;
        }
        if (!reply.ok()) {
            toast(SocialApi.error(reply), false);
            return;
        }
        toast("Паёк: +" + reply.body.optInt("xp") + " опыта · день " + reply.body.optInt("days") + " подряд", true);
        JSONObject optJSONObject = reply.body.optJSONObject("view");
        this.conData = optJSONObject;
        if (optJSONObject != null && "ts".equals(this.conGame)) {
            setContractsBadge(this.conData.optInt("claimable"));
        }
        loadMe(true);
        renderContracts();
    }

    private View seasonCard(JSONObject jSONObject) {
        String str;
        JSONObject optJSONObject = jSONObject.optJSONObject("season");
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.addView(new SocialViews.Scene(this.ctx, "season"), new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(80);
        linearLayout.setPadding(px(12.0f), px(6.0f), px(12.0f), px(8.0f));
        TextView text = text(optJSONObject == null ? "СЕЗОН" : optJSONObject.optString("name").toUpperCase(SocialViews.RU), 20.0f, -1186094, true);
        text.setLetterSpacing(0.1f);
        text.setShadowLayer(px(8.0f), 0.0f, px(1.0f), -436207616);
        linearLayout.addView(text);
        int optInt = optJSONObject == null ? 0 : optJSONObject.optInt("daysLeft");
        TextView text2 = text("До конца сезона " + optInt + " " + SocialViews.plural(optInt, "день", "дня", "дней") + ". Лучшим — медали и место в истории", 11.5f, -2568008, false);
        text2.setShadowLayer((float) px(6.0f), 0.0f, (float) px(1.0f), -436207616);
        linearLayout.addView(text2);
        JSONObject optJSONObject2 = optJSONObject == null ? null : optJSONObject.optJSONObject("me");
        if (this.me != null) {
            if (optJSONObject2 != null && optJSONObject2.optInt("place") > 0) {
                str = "Вы: #" + optJSONObject2.optInt("place") + " · " + ShopPage.fmt(optJSONObject2.optLong("xp")) + " опыта за сезон";
            } else {
                str = "Вы ещё не в сезоне — играйте и закрывайте контракты";
            }
            TextView text3 = text(str, 12.0f, -13702, true);
            text3.setShadowLayer(px(6.0f), 0.0f, px(1.0f), -436207616);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
            layoutParams.topMargin = px(4.0f);
            linearLayout.addView(text3, layoutParams);
        }
        SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Открыть сезон", true);
        plate.textDp = 14.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda214
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11221lambda$seasonCard$310$rustalkertsSocialPage(view);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, px(40.0f));
        layoutParams2.topMargin = px(8.0f);
        linearLayout.addView(plate, layoutParams2);
        frameLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda215
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11222lambda$seasonCard$311$rustalkertsSocialPage(view);
            }
        });
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        return frameLayout;
    }

    /* renamed from: lambda$seasonCard$310$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11221lambda$seasonCard$310$rustalkertsSocialPage(View view) {
        go(this.seasonHub);
    }

    /* renamed from: lambda$seasonCard$311$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11222lambda$seasonCard$311$rustalkertsSocialPage(View view) {
        go(this.seasonHub);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildSeasonHub() {
        String str;
        this.tab = TAB_CONTRACTS;
        if (this.seasonData != null) {
            renderSeasonHub();
        } else {
            setLoading("Сверяю сезон…");
        }
        JSONObject jSONObject = this.me;
        if (jSONObject != null) {
            str = "?id=" + jSONObject.optString("id");
        } else {
            str = "";
        }
        call(false, "season" + str, null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda126
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10918lambda$buildSeasonHub$312$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$buildSeasonHub$312$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10918lambda$buildSeasonHub$312$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            if (this.seasonData == null) {
                setError(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), new SocialPage$$ExternalSyntheticLambda323(this));
            }
        } else {
            this.seasonData = reply.body;
            if (this.current == this.seasonHub) {
                renderSeasonHub();
            }
        }
    }

    private int drawableId(String str) {
        return this.ctx.getResources().getIdentifier("ts__" + str, "drawable", "ru.stalker.soc");
    }

    private FrameLayout artCard(String str, int i) {
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setBackground(new HubViews.Panel(this.ctx, false));
        int drawableId = drawableId(str);
        ImageView imageView = new ImageView(this.ctx);
        Context context = this.ctx;
        if (drawableId != 0) {
            i = drawableId;
        }
        imageView.setImageBitmap(SocialArt.bmp(context, i));
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        layoutParams.setMargins(px(1.0f), px(1.0f), px(1.0f), px(1.0f));
        frameLayout.addView(imageView, layoutParams);
        View view = new View(this.ctx);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{268961799, 805832711, -267909113}));
        frameLayout.addView(view, layoutParams);
        View view2 = new View(this.ctx);
        view2.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-1341650937, 537397255, 526343}));
        frameLayout.addView(view2, layoutParams);
        return frameLayout;
    }

    private View seasonTile(String str, String str2, String str3, String str4, final Runnable runnable) {
        FrameLayout artCard = artCard(str, ru.stalker.soc.R.drawable.ts__sc_season_bg);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(80);
        linearLayout.setPadding(px(12.0f), px(10.0f), px(12.0f), px(12.0f));
        TextView text = text(str2, 10.0f, -1006284, true);
        text.setLetterSpacing(0.16f);
        text.setShadowLayer(px(6.0f), 0.0f, px(1.0f), -436207616);
        linearLayout.addView(text);
        TextView text2 = text(str3, 18.0f, -1186094, true);
        text2.setLetterSpacing(0.06f);
        text2.setShadowLayer(px(8.0f), 0.0f, px(1.0f), -436207616);
        linearLayout.addView(text2);
        TextView text3 = text(str4, 11.0f, -2304574, false);
        text3.setShadowLayer(px(6.0f), 0.0f, px(1.0f), -436207616);
        text3.setMaxLines(2);
        linearLayout.addView(text3);
        artCard.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        artCard.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda79
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        pressable(artCard);
        return artCard;
    }

    private void renderSeasonHub() {
        JSONObject jSONObject = this.seasonData;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        char c = 1;
        linearLayout.setOrientation(1);
        linearLayout.setPadding(px(10.0f), px(8.0f), px(10.0f), px(12.0f));
        FrameLayout artCard = artCard("sc_season_hist", ru.stalker.soc.R.drawable.ts__sc_season_bg);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setGravity(80);
        linearLayout2.setPadding(px(18.0f), px(12.0f), px(18.0f), px(16.0f));
        int optInt = jSONObject.optInt("daysLeft");
        TextView text = text("СЕЗОН СООБЩЕСТВА · ВСЕ ЧЕТЫРЕ ИГРЫ", 11.0f, -1006284, true);
        text.setLetterSpacing(0.18f);
        text.setShadowLayer(px(6.0f), 0.0f, px(1.0f), -436207616);
        linearLayout2.addView(text);
        TextView text2 = text(jSONObject.optString("name", "Сезон").toUpperCase(SocialViews.RU), 40.0f, -1186094, true);
        text2.setLetterSpacing(0.08f);
        text2.setShadowLayer(px(10.0f), 0.0f, px(2.0f), -268435456);
        linearLayout2.addView(text2);
        TextView text3 = text("До конца сезона " + optInt + " " + SocialViews.plural(optInt, "день", "дня", "дней") + ". Лучшим — медали, место в летописи Зоны и призы в жетонах", 13.0f, -1516352, false);
        text3.setShadowLayer((float) px(6.0f), 0.0f, (float) px(1.0f), -436207616);
        linearLayout2.addView(text3);
        if (this.me != null) {
            TextView text4 = text("Ваш путь: уровень " + jSONObject.optInt("level") + " из 50 · " + ShopPage.fmt(jSONObject.optLong("xp")) + " опыта за сезон", 13.5f, -13702, true);
            text4.setShadowLayer((float) px(6.0f), 0.0f, (float) px(1.0f), -436207616);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
            layoutParams.topMargin = px(4.0f);
            linearLayout2.addView(text4, layoutParams);
        }
        artCard.addView(linearLayout2, new FrameLayout.LayoutParams(-1, -1));
        linearLayout.addView(artCard, new LinearLayout.LayoutParams(-1, px(190.0f)));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(0);
        String[][] strArr = {new String[]{"sc_season_path", "50 УРОВНЕЙ", "ПУТЬ СТАЛКЕРА", "Рамки, звания и цвета ника за опыт сезона"}, new String[]{"sc_season_stand", "ВСЯ ЗОНА", "РЕЙТИНГ СЕЗОНА", "Кто сейчас впереди — в живой таблице"}, new String[]{"sc_season_letopis", "ИСТОРИЯ", "ЛЕТОПИСЬ СЕЗОНОВ", "Стенд итогов: призёры, сотня, цифры"}};
        Runnable[] runnableArr = {new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda497
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11210lambda$renderSeasonHub$314$rustalkertsSocialPage();
            }
        }, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda498
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11211lambda$renderSeasonHub$315$rustalkertsSocialPage();
            }
        }, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda499
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11212lambda$renderSeasonHub$316$rustalkertsSocialPage();
            }
        }};
        int i = 0;
        while (i < 3) {
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, px(150.0f), 1.0f);
            layoutParams2.setMargins(i == 0 ? 0 : px(4.0f), px(8.0f), i == 2 ? 0 : px(4.0f), 0);
            String[] strArr2 = strArr[i];
            int i2 = i;
            linearLayout3.addView(seasonTile(strArr2[0], strArr2[c], strArr2[2], strArr2[3], runnableArr[i2]), layoutParams2);
            i = i2 + 1;
            c = 1;
        }
        linearLayout.addView(linearLayout3);
        setScreen(scroll(linearLayout));
    }

    /* renamed from: lambda$renderSeasonHub$314$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11210lambda$renderSeasonHub$314$rustalkertsSocialPage() {
        go(this.seasonScreen);
    }

    /* renamed from: lambda$renderSeasonHub$315$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11211lambda$renderSeasonHub$315$rustalkertsSocialPage() {
        this.topPeriod = "season";
        this.topIdx = 0;
        m11078lambda$new$0$rustalkertsSocialPage(2);
    }

    /* renamed from: lambda$renderSeasonHub$316$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11212lambda$renderSeasonHub$316$rustalkertsSocialPage() {
        go(new SocialPage$$ExternalSyntheticLambda67(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildSeasonHistory() {
        String str;
        this.tab = TAB_CONTRACTS;
        if (this.seasonsHist == null) {
            setLoading("Поднимаю летопись сезонов…");
        } else {
            renderSeasonHistory();
        }
        JSONObject jSONObject = this.me;
        if (jSONObject != null) {
            str = "?id=" + jSONObject.optString("id");
        } else {
            str = "";
        }
        call(false, "seasons" + str, null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda402
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10917lambda$buildSeasonHistory$317$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$buildSeasonHistory$317$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10917lambda$buildSeasonHistory$317$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply != null && reply.ok()) {
            this.seasonsHist = reply.body;
            renderSeasonHistory();
        } else if (this.seasonsHist == null) {
            setError(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), new SocialPage$$ExternalSyntheticLambda67(this));
        }
    }

    private static String dmy(String str) {
        if (str == null || str.length() < 10) {
            return "";
        }
        return str.substring(8, 10) + "." + str.substring(5, TAB_COOP);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v19, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r1v5, types: [android.view.View, android.widget.FrameLayout] */
    /* JADX WARN: Type inference failed for: r2v1, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r2v2, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r2v3 */
    /* JADX WARN: Type inference failed for: r2v30 */
    /* JADX WARN: Type inference failed for: r2v31 */
    /* JADX WARN: Type inference failed for: r2v8, types: [android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r32v0, types: [ru.stalker.ts.SocialPage] */
    /* JADX WARN: Type inference failed for: r4v49, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r6v38, types: [android.view.View, android.widget.FrameLayout] */
    /* JADX WARN: Type inference failed for: r8v39, types: [android.view.View, android.widget.LinearLayout] */
    private void renderSeasonHistory() {
        JSONArray jSONArray;
        int i;
        JSONArray jSONArray2;
        int i2;
        JSONArray optJSONArray = this.seasonsHist.optJSONArray("seasons");
        ?? linearLayout = new LinearLayout(this.ctx);
        int i3 = 1;
        linearLayout.setOrientation(1);
        linearLayout.setPadding(px(10.0f), px(8.0f), px(10.0f), px(16.0f));
        if (optJSONArray == null || optJSONArray.length() == 0) {
            linearLayout.addView(text("Первый сезон ещё идёт — итоги появятся после его конца", 13.0f, -1186094, false));
            setScreen(scroll(linearLayout));
            return;
        }
        int max = Math.max(0, Math.min(this.seasonsIdx, optJSONArray.length() - 1));
        this.seasonsIdx = max;
        JSONObject optJSONObject = optJSONArray.optJSONObject(max);
        if (optJSONArray.length() > 1) {
            LinearLayout linearLayout2 = new LinearLayout(this.ctx);
            linearLayout2.setOrientation(0);
            final int i4 = 0;
            while (i4 < optJSONArray.length()) {
                SocialViews.Plate plate = new SocialViews.Plate(this.ctx, optJSONArray.optJSONObject(i4).optString("name"), i4 == this.seasonsIdx);
                plate.textDp = 12.0f;
                plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda224
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        SocialPage.this.m11203lambda$renderSeasonHistory$318$rustalkertsSocialPage(i4, view);
                    }
                });
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(110.0f), px(34.0f));
                layoutParams.rightMargin = px(6.0f);
                linearLayout2.addView(plate, layoutParams);
                i4++;
            }
            linearLayout.addView(linearLayout2);
        }
        ?? frameLayout = new FrameLayout(this.ctx);
        frameLayout.setBackground(new HubViews.Panel(this.ctx, false));
        ImageView imageView = new ImageView(this.ctx);
        String str = "drawable";
        String str2 = "ru.stalker.soc";
        int identifier = this.ctx.getResources().getIdentifier("ts__sc_season_letopis", "drawable", "ru.stalker.soc");
        Context context = this.ctx;
        if (identifier == 0) {
            identifier = ru.stalker.soc.R.drawable.ts__sc_season_bg;
        }
        imageView.setImageBitmap(SocialArt.bmp(context, identifier));
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-1, -1);
        layoutParams2.setMargins(px(1.0f), px(1.0f), px(1.0f), px(1.0f));
        frameLayout.addView(imageView, layoutParams2);
        View view = new View(this.ctx);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{805832711, 1611139079, -267909113}));
        frameLayout.addView(view, layoutParams2);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        linearLayout3.setGravity(80);
        linearLayout3.setPadding(px(12.0f), px(6.0f), px(12.0f), px(8.0f));
        TextView text = text("ЛЕТОПИСЬ ЗОНЫ · " + dmy(optJSONObject.optString("start")) + " – " + dmy(optJSONObject.optString("last")), 10.5f, -1006284, true);
        text.setLetterSpacing(0.16f);
        linearLayout3.addView(text);
        TextView text2 = text(("Итоги · " + optJSONObject.optString("name")).toUpperCase(SocialViews.RU), 24.0f, -1186094, true);
        text2.setLetterSpacing(0.08f);
        text2.setShadowLayer((float) px(8.0f), 0.0f, (float) px(1.0f), -436207616);
        linearLayout3.addView(text2);
        int optInt = optJSONObject.optInt("me");
        TextView text3 = text(optInt > 0 ? "Вы — #" + optInt + " из всей Зоны. Медаль сезона уже в личном деле" : "Сотня лучших сталкеров сезона. Призёры по категориям забирают жетоны в «Призах»", 12.0f, optInt > 0 ? -13702 : -2304574, optInt > 0);
        text3.setShadowLayer(px(6.0f), 0.0f, px(1.0f), -436207616);
        linearLayout3.addView(text3);
        frameLayout.addView(linearLayout3, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, px(170.0f));
        layoutParams3.topMargin = px(6.0f);
        linearLayout.addView(frameLayout, layoutParams3);
        JSONObject optJSONObject2 = optJSONObject.optJSONObject("totals");
        int i5 = 2;
        float f = 4.0f;
        int i6 = 17;
        if (optJSONObject2 != null) {
            linearLayout.addView(histHead("СЕЗОН В ЦИФРАХ"));
            String[][] strArr = {new String[]{"players", "сталкеров"}, new String[]{"hours", "часов в Зоне"}, new String[]{"km", "км пройдено"}, new String[]{"quests", "заданий"}, new String[]{"killsStalker", "убито сталкеров"}, new String[]{"killsMutant", "убито мутантов"}, new String[]{"artefacts", "артефактов"}, new String[]{"vodka", "бутылок водки"}};
            int i7 = 0;
            while (i7 < i5) {
                ?? linearLayout4 = new LinearLayout(this.ctx);
                linearLayout4.setOrientation(0);
                int i8 = 0;
                while (i8 < 4) {
                    String[] strArr2 = strArr[(i7 * 4) + i8];
                    LinearLayout linearLayout5 = new LinearLayout(this.ctx);
                    linearLayout5.setOrientation(i3);
                    linearLayout5.setGravity(i6);
                    linearLayout5.setPadding(px(f), px(8.0f), px(f), px(8.0f));
                    linearLayout5.setBackground(new HubViews.Panel(this.ctx, true, -669312490, -535818483));
                    TextView text4 = text(ShopPage.fmt(optJSONObject2.optLong(strArr2[0])), 17.0f, -13702, true);
                    text4.setGravity(17);
                    linearLayout5.addView(text4);
                    TextView text5 = text(strArr2[1], 10.0f, -4673382, false);
                    text5.setGravity(17);
                    linearLayout5.addView(text5);
                    LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams4.setMargins(px(2.0f), px(2.0f), px(2.0f), px(2.0f));
                    linearLayout4.addView(linearLayout5, layoutParams4);
                    i8++;
                    i3 = 1;
                    f = 4.0f;
                    i6 = 17;
                }
                linearLayout.addView(linearLayout4);
                i7++;
                i3 = 1;
                i5 = 2;
                f = 4.0f;
                i6 = 17;
            }
        }
        JSONArray optJSONArray2 = optJSONObject.optJSONArray("games");
        if (optJSONArray2 != null && optJSONArray2.length() > 0) {
            linearLayout.addView(histHead("ИГРЫ СЕЗОНА"));
            long j = 1;
            for (int i9 = 0; i9 < optJSONArray2.length(); i9++) {
                j = Math.max(j, optJSONArray2.optJSONObject(i9).optLong("xp"));
            }
            int i10 = 0;
            while (i10 < optJSONArray2.length()) {
                JSONObject optJSONObject3 = optJSONArray2.optJSONObject(i10);
                final float optLong = optJSONObject3.optLong("xp") / j;
                LinearLayout linearLayout6 = new LinearLayout(this.ctx);
                linearLayout6.setOrientation(1);
                JSONArray jSONArray3 = optJSONArray2;
                linearLayout6.setPadding(px(10.0f), px(6.0f), px(10.0f), px(6.0f));
                linearLayout6.setBackground(new HubViews.Panel(this.ctx, true, -669312490, -535818483));
                linearLayout6.addView(text(gameName(optJSONObject3.optString("game")) + "  ·  " + ShopPage.fmt(optJSONObject3.optLong("players")) + " сталкеров  ·  в сотне: " + optJSONObject3.optInt("top"), 12.0f, -1186094, true));
                View view2 = new View(this.ctx) { // from class: ru.stalker.ts.SocialPage.22
                    final Paint p = new Paint(1);

                    @Override // android.view.View
                    protected void onDraw(Canvas canvas) {
                        float width = getWidth();
                        float height = getHeight();
                        this.p.setColor(872415231);
                        float f2 = height / 2.0f;
                        canvas.drawRoundRect(0.0f, 0.0f, width, height, f2, f2, this.p);
                        this.p.setColor(-1006284);
                        canvas.drawRoundRect(0.0f, 0.0f, Math.max(height, width * optLong), height, f2, f2, this.p);
                    }
                };
                LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, px(6.0f));
                layoutParams5.topMargin = px(5.0f);
                linearLayout6.addView(view2, layoutParams5);
                LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams6.bottomMargin = px(4.0f);
                linearLayout.addView(linearLayout6, layoutParams6);
                i10++;
                optJSONArray2 = jSONArray3;
            }
        }
        JSONArray optJSONArray3 = optJSONObject.optJSONArray("awards");
        if (optJSONArray3 != null && optJSONArray3.length() > 0) {
            linearLayout.addView(histHead("ПРИЗЁРЫ СЕЗОНА"));
            JSONObject jSONObject = this.me;
            String optString = jSONObject == null ? "" : jSONObject.optString("id");
            int i11 = 0;
            linearLayout = linearLayout;
            while (i11 < optJSONArray3.length()) {
                JSONObject optJSONObject4 = optJSONArray3.optJSONObject(i11);
                ?? frameLayout2 = new FrameLayout(this.ctx);
                frameLayout2.setBackground(new HubViews.Panel(this.ctx, true, -534110192, -535818483));
                int identifier2 = this.ctx.getResources().getIdentifier("ts__sc_season_stand", str, str2);
                if (identifier2 != 0) {
                    ImageView imageView2 = new ImageView(this.ctx);
                    imageView2.setImageBitmap(SocialArt.bmp(this.ctx, identifier2));
                    imageView2.setScaleType(ImageView.ScaleType.CENTER_CROP);
                    imageView2.setAlpha(0.55f);
                    FrameLayout.LayoutParams layoutParams7 = new FrameLayout.LayoutParams(-1, -1);
                    jSONArray = optJSONArray3;
                    layoutParams7.setMargins(px(1.0f), px(1.0f), px(1.0f), px(1.0f));
                    frameLayout2.addView(imageView2, layoutParams7);
                    View view3 = new View(this.ctx);
                    view3.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-1727526905, 1074268167, -871888889}));
                    frameLayout2.addView(view3, layoutParams7);
                } else {
                    jSONArray = optJSONArray3;
                }
                ?? linearLayout7 = new LinearLayout(this.ctx);
                linearLayout7.setOrientation(1);
                linearLayout7.setPadding(px(10.0f), px(8.0f), px(10.0f), px(8.0f));
                LinearLayout linearLayout8 = new LinearLayout(this.ctx);
                linearLayout8.setOrientation(0);
                linearLayout8.setGravity(16);
                int identifier3 = this.ctx.getResources().getIdentifier("ts__sc_season_cat_" + optJSONObject4.optString("cat"), str, str2);
                if (identifier3 != 0) {
                    ImageView imageView3 = new ImageView(this.ctx);
                    imageView3.setImageBitmap(SocialArt.bmp(this.ctx, identifier3));
                    LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(px(40.0f), px(40.0f));
                    layoutParams8.rightMargin = px(8.0f);
                    linearLayout8.addView(imageView3, layoutParams8);
                }
                TextView text6 = text(optJSONObject4.optString("title").toUpperCase(SocialViews.RU), 14.0f, -1006284, true);
                text6.setLetterSpacing(0.1f);
                text6.setShadowLayer(px(6.0f), 0.0f, px(1.0f), -436207616);
                linearLayout8.addView(text6);
                linearLayout7.addView(linearLayout8);
                JSONArray optJSONArray4 = optJSONObject4.optJSONArray("places");
                ?? linearLayout9 = new LinearLayout(this.ctx);
                linearLayout9.setOrientation(0);
                int i12 = 0;
                Object obj = linearLayout;
                while (optJSONArray4 != null && i12 < optJSONArray4.length()) {
                    JSONObject optJSONObject5 = optJSONArray4.optJSONObject(i12);
                    final String optString2 = optJSONObject5.optString("profile");
                    int optInt2 = optJSONObject5.optInt("place");
                    int i13 = i11;
                    if (optInt2 == 1) {
                        jSONArray2 = optJSONArray4;
                        i = -13702;
                    } else {
                        i = optInt2 == 2 ? -2565928 : -2841766;
                        jSONArray2 = optJSONArray4;
                    }
                    int i14 = i12;
                    LinearLayout linearLayout10 = new LinearLayout(this.ctx);
                    linearLayout10.setOrientation(1);
                    linearLayout10.setGravity(1);
                    String str3 = str;
                    JSONObject jSONObject2 = optJSONObject;
                    String str4 = str2;
                    Object obj2 = obj;
                    linearLayout10.setPadding(px(4.0f), px(6.0f), px(4.0f), px(4.0f));
                    if (optString2.equals(optString)) {
                        i2 = 1;
                        linearLayout10.setBackground(new HubViews.Panel(this.ctx, true, -532665588, -400550394));
                    } else {
                        i2 = 1;
                    }
                    ImageView imageView4 = new ImageView(this.ctx);
                    imageView4.setImageBitmap(SocialArt.avatar(this.ctx, optJSONObject5.optInt("portrait", i2)));
                    imageView4.setScaleType(ImageView.ScaleType.CENTER_CROP);
                    int px = px(optInt2 == i2 ? 46.0f : 38.0f);
                    linearLayout10.addView(imageView4, new LinearLayout.LayoutParams(px, px));
                    TextView text7 = text("#" + optInt2 + " " + optJSONObject5.optString("nick"), optInt2 == 1 ? 13.0f : 12.0f, i, true);
                    text7.setGravity(17);
                    text7.setSingleLine(true);
                    text7.setEllipsize(TextUtils.TruncateAt.END);
                    linearLayout10.addView(text7);
                    TextView text8 = text(ShopPage.fmt(optJSONObject5.optLong("value")) + " " + optJSONObject4.optString("unit"), 10.5f, -2304574, false);
                    text8.setGravity(17);
                    linearLayout10.addView(text8);
                    TextView text9 = text("+" + ShopPage.fmt(optJSONObject5.optLong("tokens")) + " жетонов", 11.0f, -13702, true);
                    text9.setGravity(17);
                    linearLayout10.addView(text9);
                    linearLayout10.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda225
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view4) {
                            SocialPage.this.m11205lambda$renderSeasonHistory$320$rustalkertsSocialPage(optString2, view4);
                        }
                    });
                    linearLayout9.addView(linearLayout10, new LinearLayout.LayoutParams(0, -2, 1.0f));
                    i12 = i14 + 1;
                    i11 = i13;
                    optJSONArray4 = jSONArray2;
                    str = str3;
                    str2 = str4;
                    optJSONObject = jSONObject2;
                    obj = obj2;
                }
                Object obj3 = obj;
                LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams9.topMargin = px(6.0f);
                linearLayout7.addView(linearLayout9, layoutParams9);
                frameLayout2.addView(linearLayout7, new FrameLayout.LayoutParams(-1, -2));
                LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams10.bottomMargin = px(6.0f);
                ?? r2 = obj3;
                r2.addView(frameLayout2, layoutParams10);
                i11++;
                optJSONArray3 = jSONArray;
                str = str;
                str2 = str2;
                optJSONObject = optJSONObject;
                linearLayout = r2;
            }
        }
        JSONArray jSONArray4 = optJSONArray3;
        JSONObject jSONObject3 = optJSONObject;
        JSONArray optJSONArray5 = jSONObject3.optJSONArray("best");
        if ((jSONArray4 == null || jSONArray4.length() == 0) && optJSONArray5 != null && optJSONArray5.length() > 0) {
            linearLayout.addView(histHead("ГЕРОИ СЕЗОНА"));
            for (int i15 = 0; i15 < optJSONArray5.length(); i15++) {
                JSONObject optJSONObject6 = optJSONArray5.optJSONObject(i15);
                final String optString3 = optJSONObject6.optString("profile");
                LinearLayout linearLayout11 = new LinearLayout(this.ctx);
                linearLayout11.setOrientation(0);
                linearLayout11.setGravity(16);
                linearLayout11.setPadding(px(10.0f), px(7.0f), px(10.0f), px(7.0f));
                linearLayout11.setBackground(new HubViews.Panel(this.ctx, true, -669312490, -535818483));
                linearLayout11.addView(text(optJSONObject6.optString("title"), 12.0f, -4673382, false), new LinearLayout.LayoutParams(0, -2, 1.0f));
                linearLayout11.addView(text(optJSONObject6.optString("nick") + "  ·  " + ShopPage.fmt(optJSONObject6.optLong("value")) + " " + optJSONObject6.optString("unit"), 12.5f, -13702, true));
                linearLayout11.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda226
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view4) {
                        SocialPage.this.m11207lambda$renderSeasonHistory$322$rustalkertsSocialPage(optString3, view4);
                    }
                });
                LinearLayout.LayoutParams layoutParams11 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams11.bottomMargin = px(4.0f);
                linearLayout.addView(linearLayout11, layoutParams11);
            }
        }
        int i16 = -535818483;
        JSONArray optJSONArray6 = jSONObject3.optJSONArray("top");
        if (optJSONArray6 != null && optJSONArray6.length() > 0) {
            linearLayout.addView(histHead("СОТНЯ СЕЗОНА"));
            JSONObject jSONObject4 = this.me;
            String optString4 = jSONObject4 == null ? "" : jSONObject4.optString("id");
            int i17 = 0;
            while (i17 < optJSONArray6.length()) {
                JSONObject optJSONObject7 = optJSONArray6.optJSONObject(i17);
                final String optString5 = optJSONObject7.optString("profile");
                int optInt3 = optJSONObject7.optInt("place");
                boolean z = optInt3 <= 3;
                boolean equals = optString5.equals(optString4);
                LinearLayout linearLayout12 = new LinearLayout(this.ctx);
                linearLayout12.setOrientation(0);
                linearLayout12.setGravity(16);
                linearLayout12.setPadding(px(8.0f), px(z ? 8.0f : 5.0f), px(10.0f), px(z ? 8.0f : 5.0f));
                linearLayout12.setBackground(new HubViews.Panel(this.ctx, true, equals ? -532665588 : z ? -534110192 : -669312490, equals ? -400550394 : i16));
                int i18 = optInt3 == 1 ? -13702 : optInt3 == 2 ? -2565928 : optInt3 == 3 ? -2841766 : -6515068;
                TextView text10 = text("#" + optInt3, z ? 16.0f : 12.5f, i18, true);
                text10.setGravity(17);
                linearLayout12.addView(text10, new LinearLayout.LayoutParams(px(z ? 44.0f : 38.0f), -2));
                ImageView imageView5 = new ImageView(this.ctx);
                imageView5.setImageBitmap(SocialArt.avatar(this.ctx, optJSONObject7.optInt("portrait", 1)));
                imageView5.setScaleType(ImageView.ScaleType.CENTER_CROP);
                int px2 = px(z ? 40.0f : 28.0f);
                LinearLayout.LayoutParams layoutParams12 = new LinearLayout.LayoutParams(px2, px2);
                layoutParams12.rightMargin = px(8.0f);
                linearLayout12.addView(imageView5, layoutParams12);
                LinearLayout linearLayout13 = new LinearLayout(this.ctx);
                linearLayout13.setOrientation(1);
                linearLayout13.addView(text(optJSONObject7.optString("nick"), z ? 14.5f : 12.5f, equals ? -13702 : -1186094, true));
                linearLayout13.addView(text(gameName(optJSONObject7.optString("game")) + " · " + optJSONObject7.optString("rank") + " · ур. " + optJSONObject7.optInt("level"), 10.0f, -6515068, false));
                linearLayout12.addView(linearLayout13, new LinearLayout.LayoutParams(0, -2, 1.0f));
                linearLayout12.addView(text(ShopPage.fmt(optJSONObject7.optLong("xp")) + " опыта", z ? 13.0f : 11.5f, i18, true));
                linearLayout12.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda227
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view4) {
                        SocialPage.this.m11209lambda$renderSeasonHistory$324$rustalkertsSocialPage(optString5, view4);
                    }
                });
                LinearLayout.LayoutParams layoutParams13 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams13.bottomMargin = px(3.0f);
                linearLayout.addView(linearLayout12, layoutParams13);
                i17++;
                i16 = -535818483;
            }
        }
        setScreen(scroll(linearLayout));
    }

    /* renamed from: lambda$renderSeasonHistory$318$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11203lambda$renderSeasonHistory$318$rustalkertsSocialPage(int i, View view) {
        this.seasonsIdx = i;
        renderSeasonHistory();
    }

    /* renamed from: lambda$renderSeasonHistory$320$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11205lambda$renderSeasonHistory$320$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda428
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11204lambda$renderSeasonHistory$319$rustalkertsSocialPage(str);
            }
        });
    }

    /* renamed from: lambda$renderSeasonHistory$322$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11207lambda$renderSeasonHistory$322$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda128
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11206lambda$renderSeasonHistory$321$rustalkertsSocialPage(str);
            }
        });
    }

    /* renamed from: lambda$renderSeasonHistory$324$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11209lambda$renderSeasonHistory$324$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda336
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11208lambda$renderSeasonHistory$323$rustalkertsSocialPage(str);
            }
        });
    }

    private TextView histHead(String str) {
        TextView text = text(str, 12.0f, -1006284, true);
        text.setLetterSpacing(0.18f);
        text.setPadding(px(2.0f), px(14.0f), 0, px(6.0f));
        return text;
    }

    void giftPicked(ShopPage.GiftItem giftItem) {
        this.giftItem = giftItem;
        this.giftKind = 0;
        this.giftQty = 1;
        Runnable runnable = this.current;
        if (runnable != null) {
            runnable.run();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildGift() {
        long j;
        this.tab = 5;
        this.tabs.sel = 5;
        this.tabs.invalidate();
        final JSONObject jSONObject = this.giftTo;
        if (jSONObject == null) {
            m11078lambda$new$0$rustalkertsSocialPage(5);
            return;
        }
        FrameLayout panel = panel();
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        SocialViews.Stage stage = new SocialViews.Stage(this.ctx);
        if (this.giftKind == 1) {
            stage.item = SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_coins);
            stage.coins = true;
            stage.name = ShopPage.fmt(this.coinAmount) + " " + SocialViews.plural(this.coinAmount, "жетон", "жетона", "жетонов");
            stage.sub = "на счёт магазина «" + gameTitle() + "»";
        } else {
            ShopPage.GiftItem giftItem = this.giftItem;
            if (giftItem != null) {
                stage.item = giftItem.icon;
                stage.name = this.giftItem.name;
                stage.sub = this.giftItem.sub;
                stage.tier = this.giftItem.tier.toUpperCase(SocialViews.RU);
                stage.tierColor = this.giftItem.tierColor;
            } else {
                stage.item = SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_crate);
                stage.coins = true;
                stage.name = "Снаряжение в подарок";
                stage.sub = "оружие, броня, артефакты, аптечки";
            }
        }
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.addView(stage, new FrameLayout.LayoutParams(-1, -1));
        if (this.giftKind == 0) {
            SocialViews.Plate plate = new SocialViews.Plate(this.ctx, this.giftItem == null ? "Выбрать в магазине" : "Сменить", false);
            plate.textDp = 12.0f;
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda347
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10883lambda$buildGift$325$rustalkertsSocialPage(jSONObject, view);
                }
            });
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(px(this.giftItem == null ? 220.0f : 120.0f), px(this.giftItem == null ? 46.0f : 36.0f), this.giftItem == null ? 17 : 8388661);
            if (this.giftItem == null) {
                layoutParams.topMargin = px(70.0f);
            } else {
                layoutParams.setMargins(0, px(8.0f), px(8.0f), 0);
            }
            frameLayout.addView(plate, layoutParams);
        }
        linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(0, -1, 1.1f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(0);
        linearLayout3.addView(kindCard("Снаряжение", ru.stalker.soc.R.drawable.ts__sc_crate, this.giftKind == 0, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda348
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10884lambda$buildGift$326$rustalkertsSocialPage();
            }
        }), new LinearLayout.LayoutParams(0, px(42.0f), 1.0f));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, px(42.0f), 1.0f);
        layoutParams2.leftMargin = px(6.0f);
        linearLayout3.addView(kindCard("Жетоны", ru.stalker.soc.R.drawable.ts__sc_coins, this.giftKind == 1, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda349
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10885lambda$buildGift$327$rustalkertsSocialPage();
            }
        }), layoutParams2);
        linearLayout2.addView(linearLayout3);
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        linearLayout4.setBackground(new HubViews.Panel(this.ctx, false, -535094762, -401468912));
        linearLayout4.setPadding(px(10.0f), px(5.0f), px(10.0f), px(5.0f));
        linearLayout4.addView(SocialViews.avatarOf(this.ctx, 1, jSONObject), new LinearLayout.LayoutParams(px(50.0f), px(50.0f)));
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        linearLayout5.setOrientation(1);
        TextView text = text("ПОДАРОК ДЛЯ", 9.0f, -1006284, true);
        text.setLetterSpacing(0.2f);
        linearLayout5.addView(text);
        TextView text2 = text(jSONObject.optString("nick"), 18.0f, -1186094, true);
        text2.setSingleLine(true);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout5.addView(text2);
        int stateOf = SocialViews.stateOf(jSONObject);
        linearLayout5.addView(text((stateOf == 2 ? "● " : "") + statusLine(jSONObject), 10.5f, stateOf == 2 ? -9708437 : stateOf == 1 ? -2050987 : -7567756, true));
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams3.leftMargin = px(10.0f);
        linearLayout4.addView(linearLayout5, layoutParams3);
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageBitmap(SocialArt.patch(this.ctx, jSONObject.optString("faction")));
        linearLayout4.addView(imageView, new LinearLayout.LayoutParams(px(38.0f), px(38.0f)));
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, px(66.0f));
        layoutParams4.topMargin = px(7.0f);
        linearLayout2.addView(linearLayout4, layoutParams4);
        if (this.giftKind == 1) {
            SocialViews.Grid grid = new SocialViews.Grid(this.ctx, 60, px(32.0f));
            grid.fixedCols = TAB_CONTRACTS;
            grid.gap = px(5.0f);
            int[] iArr = COIN_PRESETS;
            int length = iArr.length;
            int i = 0;
            while (i < length) {
                final int i2 = iArr[i];
                int i3 = i;
                grid.addView(chip(ShopPage.fmt(i2), i2 == this.coinAmount, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda350
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m10886lambda$buildGift$328$rustalkertsSocialPage(i2);
                    }
                }));
                i = i3 + 1;
            }
            LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams5.topMargin = px(8.0f);
            linearLayout2.addView(grid, layoutParams5);
        } else {
            ShopPage.GiftItem giftItem2 = this.giftItem;
            if (giftItem2 != null && giftItem2.stackable) {
                LinearLayout linearLayout6 = new LinearLayout(this.ctx);
                linearLayout6.setOrientation(0);
                linearLayout6.setGravity(16);
                TextView text3 = text("КОЛИЧЕСТВО", 10.0f, -7567756, true);
                text3.setLetterSpacing(0.14f);
                linearLayout6.addView(text3, new LinearLayout.LayoutParams(0, -2, 1.0f));
                linearLayout6.addView(stepper());
                LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams6.topMargin = px(8.0f);
                linearLayout2.addView(linearLayout6, layoutParams6);
            }
        }
        final EditText field = field("Пара слов к подарку (можно пусто)", this.giftMsg, 140, false);
        field.addTextChangedListener(new Watcher(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda351
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10887lambda$buildGift$329$rustalkertsSocialPage(field);
            }
        }));
        LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, px(46.0f));
        layoutParams7.topMargin = px(8.0f);
        linearLayout2.addView(field, layoutParams7);
        linearLayout2.addView(new View(this.ctx), new LinearLayout.LayoutParams(1, 0, 1.0f));
        if (this.giftKind == 1) {
            j = this.coinAmount;
        } else {
            j = this.giftItem != null ? r2.price * this.giftQty : 0L;
        }
        LinearLayout linearLayout7 = new LinearLayout(this.ctx);
        linearLayout7.setOrientation(0);
        linearLayout7.setGravity(16);
        TextView text4 = text("ИТОГО", 10.0f, -7567756, true);
        text4.setLetterSpacing(0.16f);
        linearLayout7.addView(text4, new LinearLayout.LayoutParams(0, -2, 1.0f));
        ImageView imageView2 = new ImageView(this.ctx);
        imageView2.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_coins));
        linearLayout7.addView(imageView2, new LinearLayout.LayoutParams(px(24.0f), px(24.0f)));
        TextView text5 = text(j > 0 ? ShopPage.fmt(j) : "—", 24.0f, -13702, true);
        text5.setShadowLayer(px(10.0f), 0.0f, 0.0f, -1997494988);
        linearLayout7.addView(text5, lpLeft(5));
        long j2 = this.balance;
        if (j2 >= 0) {
            linearLayout7.addView(text("у вас " + ShopPage.fmt(j2), 10.5f, j > this.balance ? -1748161 : -7567756, true), lpLeft(8));
        }
        linearLayout2.addView(linearLayout7);
        final SocialViews.Plate plate2 = new SocialViews.Plate(this.ctx, "Подарить", true);
        plate2.textDp = 17.0f;
        plate2.setEnabled(j > 0);
        plate2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda352
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10888lambda$buildGift$330$rustalkertsSocialPage(plate2, view);
            }
        });
        LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(-1, px(52.0f));
        layoutParams8.topMargin = px(5.0f);
        linearLayout2.addView(plate2, layoutParams8);
        LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(0, -1, 1.0f);
        layoutParams9.leftMargin = px(14.0f);
        linearLayout.addView(linearLayout2, layoutParams9);
        panel.addView(linearLayout);
        setScreen(panel);
    }

    /* renamed from: lambda$buildGift$325$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10883lambda$buildGift$325$rustalkertsSocialPage(JSONObject jSONObject, View view) {
        this.host.openGiftShop(jSONObject.optString("id"), jSONObject.optString("nick"));
    }

    /* renamed from: lambda$buildGift$326$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10884lambda$buildGift$326$rustalkertsSocialPage() {
        this.giftKind = 0;
        this.current.run();
    }

    /* renamed from: lambda$buildGift$327$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10885lambda$buildGift$327$rustalkertsSocialPage() {
        this.giftKind = 1;
        this.current.run();
    }

    /* renamed from: lambda$buildGift$328$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10886lambda$buildGift$328$rustalkertsSocialPage(int i) {
        this.coinAmount = i;
        this.current.run();
    }

    /* renamed from: lambda$buildGift$329$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10887lambda$buildGift$329$rustalkertsSocialPage(EditText editText) {
        this.giftMsg = editText.getText().toString();
    }

    /* renamed from: lambda$buildGift$330$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10888lambda$buildGift$330$rustalkertsSocialPage(SocialViews.Plate plate, View view) {
        sendGift(plate);
    }

    private View kindCard(String str, int i, boolean z, final Runnable runnable) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(17);
        HubViews.Panel panel = new HubViews.Panel(this.ctx, false, -535094762, -401468912);
        if (z) {
            panel.tint(821077300);
        }
        linearLayout.setBackground(panel);
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageBitmap(SocialArt.bmp(this.ctx, i));
        linearLayout.addView(imageView, new LinearLayout.LayoutParams(px(30.0f), px(30.0f)));
        TextView text = text(str.toUpperCase(SocialViews.RU), 11.0f, z ? -1186094 : -7567756, true);
        text.setLetterSpacing(0.16f);
        linearLayout.addView(text, lpLeft(TAB_CONTRACTS));
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda32
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        pressable(linearLayout);
        return linearLayout;
    }

    private View stepper() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setBackground(new HubViews.Panel(this.ctx, false, -535094762, -401468912));
        linearLayout.setPadding(px(4.0f), px(2.0f), px(4.0f), px(2.0f));
        TextView text = text("−", 18.0f, -1186094, true);
        text.setGravity(17);
        TextView text2 = text(String.valueOf(this.giftQty), 15.0f, -1186094, true);
        text2.setGravity(17);
        TextView text3 = text("+", 18.0f, -1186094, true);
        text3.setGravity(17);
        text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda101
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11238lambda$stepper$332$rustalkertsSocialPage(view);
            }
        });
        text3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda102
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11239lambda$stepper$333$rustalkertsSocialPage(view);
            }
        });
        linearLayout.addView(text, new LinearLayout.LayoutParams(px(34.0f), px(28.0f)));
        linearLayout.addView(text2, new LinearLayout.LayoutParams(px(34.0f), px(28.0f)));
        linearLayout.addView(text3, new LinearLayout.LayoutParams(px(34.0f), px(28.0f)));
        return linearLayout;
    }

    /* renamed from: lambda$stepper$332$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11238lambda$stepper$332$rustalkertsSocialPage(View view) {
        int i = this.giftQty;
        if (i > 1) {
            this.giftQty = i - 1;
            this.current.run();
        }
    }

    /* renamed from: lambda$stepper$333$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11239lambda$stepper$333$rustalkertsSocialPage(View view) {
        ShopPage.GiftItem giftItem = this.giftItem;
        if (giftItem == null || this.giftQty >= giftItem.maxQty) {
            return;
        }
        this.giftQty++;
        this.current.run();
    }

    private void sendGift(final SocialViews.Plate plate) {
        JSONObject body;
        if (this.giftTo == null || plate.busy) {
            return;
        }
        if (this.giftKind == 1) {
            body = SocialApi.body("to", this.giftTo.optString("id"), "kind", "coins", "tokens", Integer.valueOf(this.coinAmount), "msg", this.giftMsg.trim());
        } else if (this.giftItem == null) {
            return;
        } else {
            body = SocialApi.body("to", this.giftTo.optString("id"), "kind", "item", "s", this.giftItem.s, "n", Integer.valueOf(this.giftQty), "p", Integer.valueOf(this.giftItem.price), "msg", this.giftMsg.trim());
        }
        try {
            body.put("g", ShopApi.game(this.host.shopDir()));
        } catch (JSONException unused) {
        }
        hideKeyboard();
        plate.busy = true;
        plate.invalidate();
        final String optString = this.giftTo.optString("nick");
        call(true, "gift", body, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda400
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m11226lambda$sendGift$334$rustalkertsSocialPage(plate, optString, reply);
            }
        });
    }

    /* renamed from: lambda$sendGift$334$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11226lambda$sendGift$334$rustalkertsSocialPage(SocialViews.Plate plate, String str, ShopApi.Reply reply) {
        ShopPage.GiftItem giftItem;
        plate.busy = false;
        plate.invalidate();
        if (reply == null) {
            toast("Нет связи с сервером — жетоны не списаны", false);
            return;
        }
        if (reply.ok()) {
            long optLong = reply.body.optLong("balance", this.balance);
            this.balance = optLong;
            this.top.balance = optLong;
            this.top.invalidate();
            toast("Подарок ушёл к «" + str + "»", true);
            this.giftItem = null;
            this.giftMsg = "";
            back();
            return;
        }
        if (reply.code == 402) {
            this.balance = reply.body.optLong("balance", this.balance);
            toast("Не хватает жетонов — пополните счёт в магазине", false);
        } else {
            if (reply.code != 409 || !reply.body.has("price") || (giftItem = this.giftItem) == null) {
                toast(SocialApi.error(reply), false);
                return;
            }
            giftItem.price = reply.body.optInt("price", this.giftItem.price);
            toast("Цена обновилась — проверьте и нажмите ещё раз", false);
            this.current.run();
        }
    }

    private String gameTitle() {
        return gameName(ShopApi.game(this.host.shopDir()));
    }

    static String gameName(String str) {
        return "ts".equals(str) ? "True Stalker" : "ns".equals(str) ? "Народная солянка" : "coc".equals(str) ? "Call of Chernobyl" : "cop".equals(str) ? "Зов Припяти" : "cs".equals(str) ? "Чистое небо" : "anomaly".equals(str) ? "Аномалия" : "Тень Чернобыля";
    }

    static String gameIn(String str) {
        return "ts".equals(str) ? "«True Stalker»" : "ns".equals(str) ? "«Народной солянке»" : "coc".equals(str) ? "«Call of Chernobyl»" : "cop".equals(str) ? "«Зове Припяти»" : "cs".equals(str) ? "«Чистом небе»" : "anomaly".equals(str) ? "«Аномалии»" : "«Тени Чернобыля»";
    }

    static String gameOf(String str) {
        return "ts".equals(str) ? "«True Stalker»" : "ns".equals(str) ? "«Народной солянки»" : "coc".equals(str) ? "«Call of Chernobyl»" : "cop".equals(str) ? "«Зова Припяти»" : "cs".equals(str) ? "«Чистого неба»" : "anomaly".equals(str) ? "«Аномалии»" : "«Тени Чернобыля»";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildGifts() {
        this.tab = 5;
        if (this.me == null) {
            buildNeedProfile("Подарки", "Создайте сталкера — и друзья смогут дарить вам оружие, броню и жетоны");
            return;
        }
        setLoading("Разбираю посылки…");
        call(false, "gifts?id=" + this.me.optString("id"), null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda393
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10890lambda$buildGifts$336$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$buildGifts$336$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10890lambda$buildGifts$336$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            setError(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), new SocialPage$$ExternalSyntheticLambda86(this));
            return;
        }
        renderGifts(reply.body);
        if (this.badgeGifts > 0) {
            call(true, "gifts", SocialApi.body("action", "seen"), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda87
                @Override // ru.stalker.ts.SocialPage.Reply
                public final void done(ShopApi.Reply reply2) {
                    SocialPage.this.m10889lambda$buildGifts$335$rustalkertsSocialPage(reply2);
                }
            });
        }
    }

    /* renamed from: lambda$buildGifts$335$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10889lambda$buildGifts$335$rustalkertsSocialPage(ShopApi.Reply reply) {
        loadMe(true);
    }

    private void renderGifts(JSONObject jSONObject) {
        final JSONArray optJSONArray = jSONObject.optJSONArray("received");
        final JSONArray optJSONArray2 = jSONObject.optJSONArray("sent");
        int length = optJSONArray == null ? 0 : optJSONArray.length();
        int length2 = optJSONArray2 == null ? 0 : optJSONArray2.length();
        int i = 0;
        long j = 0;
        for (int i2 = 0; i2 < length; i2++) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i2);
            if (optJSONObject != null) {
                if (!optJSONObject.optBoolean("seen")) {
                    i++;
                }
                if ("coins".equals(optJSONObject.optString("kind"))) {
                    j += optJSONObject.optLong("tokens");
                }
            }
        }
        Side side = new Side("sc_hero_gifts", "Посылки Зоны", length == 0 ? "Посылок пока нет" : "Получено " + length, i > 0 ? "Новых: " + i + ". Снаряжение уже ждёт в игре, жетоны — на счёте" : "Друзья дарят снаряжение прямо в рюкзак, жетоны — сразу на счёт");
        side.add(statStrip(new String[][]{new String[]{String.valueOf(length), "получено"}, new String[]{String.valueOf(length2), "отправлено"}, new String[]{shortNum(j), "жетонов"}}, new int[]{i > 0 ? -13702 : -1186094, -1186094, j <= 0 ? -7567756 : -13702}), 0, 8);
        side.add(sideBtn("Подарить другу", true, 14.0f, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda82
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11173lambda$renderGifts$337$rustalkertsSocialPage();
            }
        }), CHAT_PAGE, 8);
        LinearLayout splitHead = splitHead("Подарки", null);
        final LinearLayout[] linearLayoutArr = {r0};
        segments(splitHead, new String[]{"Получено " + length, "Отправлено " + length2}, this.giftsSent ? 1 : 0, new IntConsumer() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda83
            @Override // java.util.function.IntConsumer
            public final void accept(int i3) {
                SocialPage.this.m11174lambda$renderGifts$338$rustalkertsSocialPage(linearLayoutArr, optJSONArray, optJSONArray2, i3);
            }
        });
        LinearLayout splitScreen = splitScreen(side.box, splitHead);
        fillGifts(splitScreen, optJSONArray, optJSONArray2);
    }

    /* renamed from: lambda$renderGifts$337$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11173lambda$renderGifts$337$rustalkertsSocialPage() {
        toast("Выберите друга: в его досье — кнопка «Подарить»", true);
        m11078lambda$new$0$rustalkertsSocialPage(3);
    }

    /* renamed from: lambda$renderGifts$338$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11174lambda$renderGifts$338$rustalkertsSocialPage(LinearLayout[] linearLayoutArr, JSONArray jSONArray, JSONArray jSONArray2, int i) {
        this.giftsSent = i == 1;
        fillGifts(linearLayoutArr[0], jSONArray, jSONArray2);
    }

    private void fillGifts(LinearLayout linearLayout, JSONArray jSONArray, JSONArray jSONArray2) {
        String str;
        clearList(linearLayout);
        if (this.giftsSent) {
            jSONArray = jSONArray2;
        }
        if (jSONArray == null || jSONArray.length() == 0) {
            boolean z = this.giftsSent;
            String str2 = z ? "Вы ещё ничего не дарили" : "Посылок пока нет";
            if (z) {
                str = "Откройте досье друга и нажмите «Подарить» — снаряжение придёт ему прямо в игру";
            } else {
                str = "Подарки от друзей приходят прямо в игру. Дружите — в Зоне принято делиться";
            }
            linearLayout.addView(emptyState("empty_gifts", str2, str, "К друзьям", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda367
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m10987lambda$fillGifts$339$rustalkertsSocialPage();
                }
            }), new LinearLayout.LayoutParams(-1, px(212.0f)));
            return;
        }
        SocialViews.Grid grid = new SocialViews.Grid(this.ctx, 118, px(136.0f));
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONObject optJSONObject = jSONArray.optJSONObject(i);
            if (optJSONObject != null) {
                grid.addView(giftTile(optJSONObject, !this.giftsSent));
            }
        }
        linearLayout.addView(grid);
    }

    /* renamed from: lambda$fillGifts$339$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10987lambda$fillGifts$339$rustalkertsSocialPage() {
        m11078lambda$new$0$rustalkertsSocialPage(3);
    }

    private View giftTile(JSONObject jSONObject, boolean z) {
        String optString;
        String str;
        String str2;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(1);
        HubViews.Panel panel = new HubViews.Panel(this.ctx, false, -535094762, -401468912);
        boolean z2 = z && !jSONObject.optBoolean("seen");
        if (z2) {
            panel.tint(653305140);
        }
        linearLayout.setBackground(panel);
        linearLayout.setPadding(px(7.0f), px(7.0f), px(7.0f), px(6.0f));
        boolean equals = "coins".equals(jSONObject.optString("kind"));
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        Context context = this.ctx;
        frameLayout.addView(new SocialViews.Tile(context, equals ? SocialArt.bmp(context, ru.stalker.soc.R.drawable.ts__sc_coins) : this.icons.get(jSONObject.optString("s")), jSONObject.optInt("n")), new FrameLayout.LayoutParams(-1, -1));
        linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(px(72.0f), px(56.0f)));
        if (equals) {
            optString = ShopPage.fmt(jSONObject.optInt("tokens")) + " " + SocialViews.plural(jSONObject.optInt("tokens"), "жетон", "жетона", "жетонов");
        } else {
            optString = this.itemNames.containsKey(jSONObject.optString("s")) ? this.itemNames.get(jSONObject.optString("s")) : jSONObject.optString("s");
        }
        TextView text = text(optString, 12.5f, -1186094, true);
        text.setSingleLine(true);
        text.setEllipsize(TextUtils.TruncateAt.END);
        text.setGravity(17);
        linearLayout.addView(text, wTop(5));
        JSONObject optJSONObject = jSONObject.optJSONObject("who");
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(17);
        if (optJSONObject != null) {
            linearLayout2.addView(SocialViews.avatarOf(this.ctx, 0, optJSONObject), new LinearLayout.LayoutParams(px(14.0f), px(14.0f)));
        }
        TextView text2 = text((z ? "от " : "для ") + (optJSONObject == null ? "?" : optJSONObject.optString("nick")), 10.5f, -13702, true);
        text2.setSingleLine(true);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(text2, lpLeft(4));
        linearLayout.addView(linearLayout2, wTop(3));
        String optString2 = jSONObject.optString("msg");
        if (equals) {
            str = "на счёте";
        } else {
            str = jSONObject.optBoolean("delivered") ? "в рюкзаке" : "придёт в игре";
        }
        if (!jSONObject.optString("game").equals(ShopApi.game(this.host.shopDir()))) {
            str = str + " · «" + gameName(jSONObject.optString("game")) + "»";
        }
        String str3 = ago(System.currentTimeMillis() - jSONObject.optLong("at")) + " назад";
        if (optString2.isEmpty()) {
            str2 = str3 + " · " + str;
        } else {
            str2 = "«" + optString2 + "»";
        }
        TextView text3 = text(str2, 9.5f, optString2.isEmpty() ? -7567756 : -3159884, false);
        if (!optString2.isEmpty()) {
            text3.setTypeface(SocialArt.COND_IT);
        }
        text3.setMaxLines(2);
        text3.setEllipsize(TextUtils.TruncateAt.END);
        text3.setGravity(17);
        linearLayout.addView(text3, wTop(3));
        if (z2) {
            TextView text4 = text("НОВОЕ", 8.0f, -15068666, true);
            text4.setLetterSpacing(0.12f);
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(-1006284);
            gradientDrawable.setCornerRadius(px(2.0f));
            text4.setBackground(gradientDrawable);
            text4.setPadding(px(4.0f), px(1.0f), px(4.0f), px(1.0f));
            frameLayout.addView(text4, new FrameLayout.LayoutParams(-2, -2, 8388661));
        }
        if (optJSONObject != null) {
            final String optString3 = optJSONObject.optString("id");
            linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda311
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10994lambda$giftTile$341$rustalkertsSocialPage(optString3, view);
                }
            });
            pressable(linearLayout);
        }
        return linearLayout;
    }

    /* renamed from: lambda$giftTile$341$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10994lambda$giftTile$341$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda161
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10993lambda$giftTile$340$rustalkertsSocialPage(str);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildFriends() {
        this.tab = 3;
        if (this.me == null) {
            buildNeedProfile("Друзья", "Создайте сталкера — и зовите друзей: увидите, где они играют, и сможете дарить им снаряжение");
            return;
        }
        this.friendFound = null;
        this.friendSuggest = null;
        if (this.friendSeg == 4) {
            this.friendSeg = 0;
        }
        setLoading("Вызываю по рации…");
        call(false, "friends?id=" + this.me.optString("id"), null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda387
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10882lambda$buildFriends$342$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$buildFriends$342$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10882lambda$buildFriends$342$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            setError(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), new SocialPage$$ExternalSyntheticLambda8(this));
        } else {
            renderFriends(reply.body);
        }
    }

    private void renderFriends(final JSONObject jSONObject) {
        int i;
        int i2;
        String str;
        JSONArray optJSONArray = jSONObject.optJSONArray("incoming");
        JSONArray optJSONArray2 = jSONObject.optJSONArray("friends");
        JSONArray optJSONArray3 = jSONObject.optJSONArray("outgoing");
        int length = optJSONArray == null ? 0 : optJSONArray.length();
        int length2 = optJSONArray3 == null ? 0 : optJSONArray3.length();
        final ArrayList arrayList = new ArrayList();
        if (optJSONArray2 != null) {
            int i3 = 0;
            i = 0;
            for (int i4 = 0; i4 < optJSONArray2.length(); i4++) {
                JSONObject optJSONObject = optJSONArray2.optJSONObject(i4);
                if (optJSONObject != null) {
                    arrayList.add(optJSONObject);
                    int stateOf = SocialViews.stateOf(optJSONObject);
                    if (stateOf > 0) {
                        i3++;
                    }
                    if (stateOf == 2) {
                        i++;
                    }
                }
            }
            i2 = i3;
        } else {
            i = 0;
            i2 = 0;
        }
        Collections.sort(arrayList, new Comparator() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda52
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return SocialPage.lambda$renderFriends$343((JSONObject) obj, (JSONObject) obj2);
            }
        });
        int size = arrayList.size();
        String str2 = size == 0 ? "Найдите своих" : size + " " + SocialViews.plural(size, "друг", "друга", "друзей");
        if (i2 > 0) {
            str = "В сети " + i2 + (i > 0 ? ", в игре " + i : "") + ". Нажмите на друга — досье, подарок, отряд";
        } else {
            str = "Нажмите на друга — откроется досье: подарок, сообщение, отряд";
        }
        Side side = new Side("sc_hero_friends", "Друзья и эфир", str2, str);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        final EditText field = field("Ник сталкера", this.query, 16, false);
        field.setTextSize(2, 12.5f);
        field.setPadding(px(10.0f), 0, px(10.0f), 0);
        field.setImeOptions(3);
        linearLayout.addView(field, new LinearLayout.LayoutParams(0, px(36.0f), 1.0f));
        SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Найти", false);
        plate.textDp = 12.0f;
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(66.0f), px(36.0f));
        layoutParams.leftMargin = px(6.0f);
        linearLayout.addView(plate, layoutParams);
        side.add(linearLayout, 0, 8);
        side.add(statStrip(new String[][]{new String[]{String.valueOf(size), "друзей"}, new String[]{String.valueOf(i2), "в сети"}, new String[]{String.valueOf(length), "заявок"}}, new int[]{-1186094, i2 > 0 ? -9708437 : -7567756, length > 0 ? -13702 : -7567756}), 0, TAB_CONTRACTS);
        final Runnable runnable = new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda53
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11171lambda$renderFriends$345$rustalkertsSocialPage(field, jSONObject);
            }
        };
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda54
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        field.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda55
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i5, KeyEvent keyEvent) {
                return SocialPage.lambda$renderFriends$347(runnable, textView, i5, keyEvent);
            }
        });
        if (this.friendSeg == 4 && this.friendFound == null) {
            this.friendSeg = 0;
        }
        ArrayList arrayList2 = new ArrayList();
        arrayList2.add("Все " + size);
        arrayList2.add("В сети " + i2);
        arrayList2.add("Заявки " + (length + length2));
        arrayList2.add("Кого позвать");
        JSONArray jSONArray = this.friendFound;
        if (jSONArray != null) {
            arrayList2.add("Найдено " + jSONArray.length());
        }
        LinearLayout splitHead = splitHead("Друзья", null);
        segments(splitHead, (String[]) arrayList2.toArray(new String[0]), this.friendSeg, new IntConsumer() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda56
            @Override // java.util.function.IntConsumer
            public final void accept(int i5) {
                SocialPage.this.m11172lambda$renderFriends$348$rustalkertsSocialPage(r2, jSONObject, arrayList, i5);
            }
        });
        LinearLayout splitScreen = splitScreen(side.box, splitHead);
        final LinearLayout[] linearLayoutArr = {splitScreen};
        fillFriends(splitScreen, jSONObject, arrayList);
    }

    static /* synthetic */ int lambda$renderFriends$343(JSONObject jSONObject, JSONObject jSONObject2) {
        int stateOf = SocialViews.stateOf(jSONObject);
        int stateOf2 = SocialViews.stateOf(jSONObject2);
        return stateOf != stateOf2 ? stateOf2 - stateOf : Long.compare(jSONObject2.optLong("lastSeen"), jSONObject.optLong("lastSeen"));
    }

    /* renamed from: lambda$renderFriends$345$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11171lambda$renderFriends$345$rustalkertsSocialPage(EditText editText, final JSONObject jSONObject) {
        this.query = editText.getText().toString().trim();
        hideKeyboard();
        if (this.query.length() < 2) {
            this.friendFound = null;
            if (this.friendSeg == 4) {
                this.friendSeg = 0;
            }
            renderFriends(jSONObject);
            return;
        }
        call(false, "search?q=" + SocialApi.q(this.query), null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda341
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m11170lambda$renderFriends$344$rustalkertsSocialPage(jSONObject, reply);
            }
        });
    }

    /* renamed from: lambda$renderFriends$344$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11170lambda$renderFriends$344$rustalkertsSocialPage(JSONObject jSONObject, ShopApi.Reply reply) {
        JSONArray optJSONArray = (reply == null || !reply.ok()) ? null : reply.body.optJSONArray("list");
        if (optJSONArray == null) {
            optJSONArray = new JSONArray();
        }
        this.friendFound = optJSONArray;
        this.friendSeg = 4;
        renderFriends(jSONObject);
    }

    static /* synthetic */ boolean lambda$renderFriends$347(Runnable runnable, TextView textView, int i, KeyEvent keyEvent) {
        runnable.run();
        return true;
    }

    /* renamed from: lambda$renderFriends$348$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11172lambda$renderFriends$348$rustalkertsSocialPage(LinearLayout[] linearLayoutArr, JSONObject jSONObject, List list, int i) {
        this.friendSeg = i;
        fillFriends(linearLayoutArr[0], jSONObject, list);
    }

    private void fillFriends(LinearLayout linearLayout, final JSONObject jSONObject, List<JSONObject> list) {
        clearList(linearLayout);
        JSONArray optJSONArray = jSONObject.optJSONArray("incoming");
        JSONArray optJSONArray2 = jSONObject.optJSONArray("outgoing");
        int i = 0;
        boolean z = optJSONArray != null && optJSONArray.length() > 0;
        int i2 = this.friendSeg;
        if (i2 == 2) {
            if (z) {
                linearLayout.addView(header("Хотят дружить", String.valueOf(optJSONArray.length())));
                linearLayout.addView(requestGrid(optJSONArray), gridLp());
            }
            if (optJSONArray2 != null && optJSONArray2.length() > 0) {
                linearLayout.addView(header("Вы позвали — ждём ответа", String.valueOf(optJSONArray2.length())), z ? wTop(4) : wTop(0));
                SocialViews.Grid grid = new SocialViews.Grid(this.ctx, 172, px(84.0f));
                while (i < optJSONArray2.length()) {
                    grid.addView(friendCard(optJSONArray2.optJSONObject(i), null, null));
                    i++;
                }
                linearLayout.addView(grid, gridLp());
            }
            if (z) {
                return;
            }
            if (optJSONArray2 == null || optJSONArray2.length() == 0) {
                linearLayout.addView(empty("Заявок нет. Найдите сталкера по нику или откройте «Кого позвать»"));
                return;
            }
            return;
        }
        if (i2 == 3) {
            if (this.friendSuggest == null) {
                linearLayout.addView(empty("Ловлю эфир…"));
                loadSuggest(linearLayout, jSONObject, list);
                return;
            }
            SocialViews.Grid grid2 = new SocialViews.Grid(this.ctx, 172, px(120.0f));
            while (i < this.friendSuggest.length()) {
                JSONObject optJSONObject = this.friendSuggest.optJSONObject(i);
                final String optString = optJSONObject.optString("id");
                grid2.addView(friendCard(optJSONObject, "В друзья", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda312
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m10985lambda$fillFriends$349$rustalkertsSocialPage(optString);
                    }
                }));
                i++;
            }
            if (grid2.getChildCount() == 0) {
                linearLayout.addView(empty("Сейчас в эфире все — уже ваши друзья или ждут ответа"));
                return;
            } else {
                linearLayout.addView(grid2);
                return;
            }
        }
        if (i2 == 4) {
            SocialViews.Grid grid3 = new SocialViews.Grid(this.ctx, 172, px(84.0f));
            if (this.friendFound != null) {
                while (i < this.friendFound.length()) {
                    JSONObject optJSONObject2 = this.friendFound.optJSONObject(i);
                    if (optJSONObject2 != null && !optJSONObject2.optString("id").equals(this.me.optString("id"))) {
                        grid3.addView(friendCard(optJSONObject2, null, null));
                    }
                    i++;
                }
            }
            if (grid3.getChildCount() != 0) {
                linearLayout.addView(grid3);
                return;
            }
            linearLayout.addView(empty("Никого с ником «" + this.query + "»"));
            return;
        }
        boolean z2 = i2 == 1;
        if (!z2 && z) {
            linearLayout.addView(header("Хотят дружить", String.valueOf(optJSONArray.length())));
            linearLayout.addView(requestGrid(optJSONArray), gridLp());
            linearLayout.addView(header("Друзья", String.valueOf(list.size())));
        }
        SocialViews.Grid grid4 = new SocialViews.Grid(this.ctx, 172, px(84.0f));
        for (JSONObject jSONObject2 : list) {
            if (!z2 || SocialViews.stateOf(jSONObject2) > 0) {
                grid4.addView(friendCard(jSONObject2, null, null));
            }
        }
        if (grid4.getChildCount() > 0) {
            linearLayout.addView(grid4, (!z || z2) ? wTop(0) : gridLp());
        } else if (z2) {
            linearLayout.addView(empty("Сейчас никого из друзей нет в сети"));
        } else {
            linearLayout.addView(emptyState("empty_friends", "Друзей пока нет", "Найдите сталкера по нику слева или позовите тех, кто сейчас в эфире: увидите, где они играют, и сможете дарить им снаряжение", "Кого позвать", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda313
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m10986lambda$fillFriends$350$rustalkertsSocialPage(jSONObject);
                }
            }), new LinearLayout.LayoutParams(-1, px(212.0f)));
        }
    }

    /* renamed from: lambda$fillFriends$349$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10985lambda$fillFriends$349$rustalkertsSocialPage(String str) {
        friendAction("add", str, new SocialPage$$ExternalSyntheticLambda8(this));
    }

    /* renamed from: lambda$fillFriends$350$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10986lambda$fillFriends$350$rustalkertsSocialPage(JSONObject jSONObject) {
        this.friendSeg = 3;
        renderFriends(jSONObject);
    }

    private SocialViews.Grid requestGrid(JSONArray jSONArray) {
        SocialViews.Grid grid = new SocialViews.Grid(this.ctx, 172, px(120.0f));
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONObject optJSONObject = jSONArray.optJSONObject(i);
            final String optString = optJSONObject.optString("id");
            grid.addView(friendCard(optJSONObject, "Принять", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda457
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11218lambda$requestGrid$351$rustalkertsSocialPage(optString);
                }
            }));
        }
        return grid;
    }

    /* renamed from: lambda$requestGrid$351$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11218lambda$requestGrid$351$rustalkertsSocialPage(String str) {
        friendAction("accept", str, new SocialPage$$ExternalSyntheticLambda8(this));
    }

    private void loadSuggest(final LinearLayout linearLayout, final JSONObject jSONObject, final List<JSONObject> list) {
        final HashSet hashSet = new HashSet();
        JSONObject jSONObject2 = this.me;
        if (jSONObject2 != null) {
            hashSet.add(jSONObject2.optString("id"));
        }
        JSONArray[] jSONArrayArr = {jSONObject.optJSONArray("incoming"), jSONObject.optJSONArray("friends"), jSONObject.optJSONArray("outgoing")};
        for (int i = 0; i < 3; i++) {
            JSONArray jSONArray = jSONArrayArr[i];
            if (jSONArray != null) {
                for (int i2 = 0; i2 < jSONArray.length(); i2++) {
                    hashSet.add(jSONArray.optJSONObject(i2).optString("id"));
                }
            }
        }
        JSONObject jSONObject3 = this.me;
        call(false, jSONObject3 != null ? "zone?lv=2&me=" + jSONObject3.optString("id") : "zone?lv=2", null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda515
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m11054lambda$loadSuggest$352$rustalkertsSocialPage(hashSet, linearLayout, jSONObject, list, reply);
            }
        });
    }

    /* renamed from: lambda$loadSuggest$352$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11054lambda$loadSuggest$352$rustalkertsSocialPage(Set set, LinearLayout linearLayout, JSONObject jSONObject, List list, ShopApi.Reply reply) {
        JSONArray jSONArray = new JSONArray();
        JSONArray optJSONArray = (reply == null || !reply.ok()) ? null : reply.body.optJSONArray("list");
        if (optJSONArray != null) {
            for (int i = 0; i < optJSONArray.length() && jSONArray.length() < 24; i++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                if (optJSONObject != null && !set.contains(optJSONObject.optString("id")) && !optJSONObject.optBoolean("friend")) {
                    jSONArray.put(optJSONObject);
                }
            }
        }
        this.friendSuggest = jSONArray;
        if (this.friendSeg != 3 || linearLayout.getParent() == null) {
            return;
        }
        fillFriends(linearLayout, jSONObject, list);
    }

    private View friendCard(final JSONObject jSONObject, String str, final Runnable runnable) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        int stateOf = SocialViews.stateOf(jSONObject);
        HubViews.Panel panel = new HubViews.Panel(this.ctx, false, -535094762, -401468912);
        if (stateOf == 2) {
            panel.tint(342613099);
        }
        linearLayout.setBackground(panel);
        linearLayout.setPadding(px(9.0f), px(8.0f), px(9.0f), px(8.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        SocialViews.Avatar avatarOf = SocialViews.avatarOf(this.ctx, 0, jSONObject);
        avatarOf.state = stateOf;
        linearLayout2.addView(avatarOf, new LinearLayout.LayoutParams(px(42.0f), px(42.0f)));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        TextView text = text(jSONObject.optString("nick"), 14.0f, HubViews.nickColor(jSONObject, -1186094), true);
        text.setSingleLine(true);
        text.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout3.addView(text);
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        JSONObject optJSONObject = jSONObject.optJSONObject("clan");
        if (optJSONObject != null) {
            linearLayout4.addView(tag(optJSONObject.optString("tag"), SocialArt.clanColor(optJSONObject.optInt("color"))));
            linearLayout4.addView(new SocialViews.LevelChip(this.ctx, Math.max(1, jSONObject.optInt("level", 1))), lpLeft(5));
        } else {
            linearLayout4.addView(new SocialViews.LevelChip(this.ctx, Math.max(1, jSONObject.optInt("level", 1))));
        }
        JSONObject optJSONObject2 = jSONObject.optJSONObject("mp");
        if (optJSONObject2 != null && optJSONObject2.optInt("matches") > 0) {
            linearLayout4.addView(new MpHq.RankBadge(this.ctx, MpHq.rankOf(optJSONObject2.optLong("points"))), lpLeftSized(5, 16, 16));
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.topMargin = px(3.0f);
        linearLayout3.addView(linearLayout4, layoutParams);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams2.leftMargin = px(8.0f);
        linearLayout2.addView(linearLayout3, layoutParams2);
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageBitmap(SocialArt.patch(this.ctx, jSONObject.optString("faction")));
        linearLayout2.addView(imageView, lpLeftSized(4, 24, 24));
        linearLayout.addView(linearLayout2);
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        linearLayout5.setOrientation(0);
        linearLayout5.setGravity(16);
        JSONObject optJSONObject3 = jSONObject.optJSONObject("online");
        int i = 2;
        if (optJSONObject3 != null && stateOf == 2) {
            TextView gameBadge = gameBadge(optJSONObject3.optString("game"));
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
            layoutParams3.rightMargin = px(5.0f);
            linearLayout5.addView(gameBadge, layoutParams3);
            i = 2;
        }
        TextView text2 = text((stateOf == i ? "● " : "") + statusLine(jSONObject), 11.0f, stateOf == i ? -9708437 : stateOf == 1 ? -2050987 : -7567756, stateOf > 0);
        text2.setSingleLine(true);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout5.addView(text2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(linearLayout5, wTop(TAB_COOP));
        if (str != null) {
            SocialViews.Plate plate = new SocialViews.Plate(this.ctx, str, true);
            plate.textDp = 12.0f;
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda345
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    runnable.run();
                }
            });
            LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, px(30.0f));
            layoutParams4.topMargin = px(7.0f);
            linearLayout.addView(plate, layoutParams4);
        }
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda346
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10992lambda$friendCard$355$rustalkertsSocialPage(jSONObject, view);
            }
        });
        pressable(linearLayout);
        return linearLayout;
    }

    /* renamed from: lambda$friendCard$354$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10991lambda$friendCard$354$rustalkertsSocialPage(JSONObject jSONObject) {
        m11234lambda$showTop$290$rustalkertsSocialPage(jSONObject.optString("id"));
    }

    /* renamed from: lambda$friendCard$355$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10992lambda$friendCard$355$rustalkertsSocialPage(final JSONObject jSONObject, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda339
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10991lambda$friendCard$354$rustalkertsSocialPage(jSONObject);
            }
        });
    }

    /* renamed from: ru.stalker.ts.SocialPage$23, reason: invalid class name */
    class AnonymousClass23 implements Runnable {
        AnonymousClass23() {
        }

        @Override // java.lang.Runnable
        public void run() {
            if (SocialPage.this.visible && SocialPage.this.tab == SocialPage.TAB_COOP && SocialPage.this.me != null) {
                if (!SocialPage.this.stack.isEmpty() || SocialPage.this.layer.getVisibility() == 0) {
                    SocialPage.this.ui.postDelayed(this, 3000L);
                } else {
                    SocialPage socialPage = SocialPage.this;
                    socialPage.call(false, socialPage.coopPath(), null, new Reply() { // from class: ru.stalker.ts.SocialPage$23$$ExternalSyntheticLambda0
                        @Override // ru.stalker.ts.SocialPage.Reply
                        public final void done(ShopApi.Reply reply) {
                            SocialPage.AnonymousClass23.this.m11262lambda$run$0$rustalkertsSocialPage$23(reply);
                        }
                    });
                }
            }
        }

        /* renamed from: lambda$run$0$ru-stalker-ts-SocialPage$23, reason: not valid java name */
        /* synthetic */ void m11262lambda$run$0$rustalkertsSocialPage$23(ShopApi.Reply reply) {
            if (reply == null || !reply.ok() || SocialPage.this.tab != SocialPage.TAB_COOP) {
                SocialPage.this.ui.postDelayed(this, 10000L);
            } else if (reply.body.toString().equals(SocialPage.this.lastCoop)) {
                SocialPage.this.ui.postDelayed(this, 6000L);
            } else {
                SocialPage.this.renderCoop(reply.body);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String coopPath() {
        JSONObject jSONObject = this.me;
        return "coop?me=" + (jSONObject == null ? "" : jSONObject.optString("id")) + "&g=ts";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildCoop() {
        this.tab = TAB_COOP;
        this.ui.removeCallbacks(this.coopPoll);
        if (this.me == null) {
            this.mpAsk = false;
            buildNeedProfile("Отряд", "Создайте сталкера — и ходите по Зоне вместе с друзьями: до трёх игроков в одной игре");
        } else {
            setLoading("Ищу отряды в эфире…");
            call(false, coopPath(), null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda131
                @Override // ru.stalker.ts.SocialPage.Reply
                public final void done(ShopApi.Reply reply) {
                    SocialPage.this.m10859lambda$buildCoop$356$rustalkertsSocialPage(reply);
                }
            });
        }
    }

    /* renamed from: lambda$buildCoop$356$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10859lambda$buildCoop$356$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            setError(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), new SocialPage$$ExternalSyntheticLambda254(this));
        } else {
            renderCoop(reply.body);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void renderCoop(JSONObject jSONObject) {
        String str;
        String str2;
        this.ui.removeCallbacks(this.coopPoll);
        this.lastCoop = jSONObject.toString();
        JSONObject optJSONObject = jSONObject.optJSONObject("mine");
        final JSONArray optJSONArray = jSONObject.optJSONArray("invites");
        final JSONArray optJSONArray2 = jSONObject.optJSONArray("open");
        JSONArray optJSONArray3 = jSONObject.optJSONArray("friends");
        if (optJSONObject != null) {
            this.coopOpen = optJSONObject.optBoolean("open");
            boolean equals = "host".equals(optJSONObject.optString("role"));
            boolean coopWaitsHost = coopWaitsHost(optJSONObject);
            String coopOtherGame = LauncherActivity.coopOtherGame(optJSONObject);
            String[] mpMode = CoopApi.mpMode(optJSONObject.optString("mode"));
            if (coopOtherGame != null) {
                str2 = coopOtherGame;
            } else {
                if (mpMode != null) {
                    str = "Сетевая игра «" + GameFiles.mpTypeName(mpMode[0]) + "» на карте «" + GameFiles.dmMapName(mpMode[1]) + "»: " + (equals ? "позовите соперников из друзей справа и нажмите «В Зону» — они войдут к вам на сервер." : "вы войдёте на сервер командира.") + " У каждого в копии игры должна быть папка mp с сетевыми картами.";
                } else if (equals) {
                    str = "Нажмите «В Зону» и загрузите сохранение: бойцы появятся рядом, как только вы окажетесь в игре. Сюжет, время и сохранения — у командира.";
                } else if (coopWaitsHost && optJSONObject.optBoolean("hostAway")) {
                    str = "Командир свернул игру. Как только он вернётся в Зону, ваша запустится сама — не закрывайте «Сталкеров».";
                } else if (coopWaitsHost) {
                    str = "Командир ещё не в Зоне. Как только он загрузит игру, ваша запустится сама — не закрывайте «Сталкеров».";
                } else {
                    str = "Командир ведёт игру — вы войдёте прямо к нему в Зону и появитесь рядом.";
                }
                str2 = str;
            }
            int optInt = optJSONObject.optInt("max", 3);
            Side side = new Side("sc_hero_coop", (mpMode == null ? "Отряд" : "Сетевая игра") + " · до " + optInt + " игроков", equals ? "Ваш отряд" : "Вы в отряде", str2);
            coopActions(side, optJSONObject, equals);
            String str3 = equals ? "Состав отряда" : "Отряд командира";
            LinearLayout splitScreen = splitScreen(side.box, splitHead(str3, optJSONObject.optInt("size") + " из " + optInt));
            if (optInt <= 4) {
                splitScreen.addView(coopSquad(optJSONObject), new LinearLayout.LayoutParams(-1, px(112.0f)));
            } else {
                splitScreen.addView(bigSquad(optJSONObject));
            }
            if (equals) {
                splitScreen.addView(header("Позвать друзей", (optJSONArray3 == null ? 0 : optJSONArray3.length()) + " в эфире"), wTop(10));
                SocialViews.Grid grid = new SocialViews.Grid(this.ctx, 172, px(120.0f));
                HashSet hashSet = new HashSet();
                JSONArray optJSONArray4 = optJSONObject.optJSONArray("members");
                if (optJSONArray4 != null) {
                    for (int i = 0; i < optJSONArray4.length(); i++) {
                        hashSet.add(optJSONArray4.optJSONObject(i).optString("id"));
                    }
                }
                if (optJSONArray3 != null) {
                    for (int i2 = 0; i2 < optJSONArray3.length(); i2++) {
                        final JSONObject optJSONObject2 = optJSONArray3.optJSONObject(i2);
                        final String optString = optJSONObject2.optString("id");
                        if (!hashSet.contains(optString)) {
                            grid.addView(friendCard(optJSONObject2, "Позвать", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda277
                                @Override // java.lang.Runnable
                                public final void run() {
                                    SocialPage.this.m11145lambda$renderCoop$357$rustalkertsSocialPage(optString, optJSONObject2);
                                }
                            }));
                        }
                    }
                }
                if (grid.getChildCount() > 0) {
                    splitScreen.addView(grid, gridLp());
                } else {
                    splitScreen.addView(empty("Друзей этой игры в эфире нет. Откройте отряд для всех — и вступить сможет любой сталкер."));
                }
            }
            splitScreen.addView(coopLinkLine(optJSONObject.optString("relay", "stalker-mobile.ru:5450")), wTop(8));
            if (mpMode == null) {
                splitScreen.addView(text("Сюжет, время, сохранения и мир — у командира. Боец приходит в его Зону со стартовым снаряжением: вещи из своей одиночной игры в отряд не переносятся.", 11.0f, -7567756, false), wTop(TAB_CONTRACTS));
            }
            splitScreen.addView(text(COOP_BETA, 10.5f, -7567756, false), wTop(10));
            if (!equals && this.coopAutoStart && !coopWaitsHost && coopOtherGame == null) {
                m11237lambda$startCoopGame$374$rustalkertsSocialPage(optJSONObject);
            }
            this.ui.postDelayed(this.coopPoll, coopWaitsHost ? 3000L : 6000L);
        } else {
            Side side2 = new Side("sc_hero_coop", "Кооператив · бета · до 3 игроков", "Совместный поход", "Командир ведёт свою игру, бойцы входят к нему в Зону и идут рядом: общие враги, общая добыча, один сюжет");
            side2.add(sideBtn("Собрать отряд", true, 14.0f, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda278
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11146lambda$renderCoop$358$rustalkertsSocialPage();
                }
            }), CHAT_PAGE, 8);
            LinearLayout linearLayout = new LinearLayout(this.ctx);
            linearLayout.setOrientation(0);
            linearLayout.setGravity(16);
            linearLayout.addView(sideBtn("Сетевая игра", false, 12.5f, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda279
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.pickMpMode();
                }
            }), new LinearLayout.LayoutParams(0, px(34.0f), 1.0f));
            boolean z = this.coopOpen;
            final TextView chip = chip(z ? "Для всех" : "По приглашению", z, null);
            chip.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda280
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11147lambda$renderCoop$359$rustalkertsSocialPage(chip, view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, px(30.0f));
            layoutParams.leftMargin = px(6.0f);
            linearLayout.addView(chip, layoutParams);
            side2.add(linearLayout, 0, TAB_CONTRACTS);
            int length = optJSONArray == null ? 0 : optJSONArray.length();
            int length2 = optJSONArray2 == null ? 0 : optJSONArray2.length();
            int i3 = this.coopSeg;
            if (i3 < 0 || (i3 == 1 && length == 0)) {
                this.coopSeg = length > 0 ? 1 : 0;
            }
            LinearLayout splitHead = splitHead("Отряды в эфире", null);
            segments(splitHead, new String[]{"Открытые " + length2, "Зовут вас " + length}, this.coopSeg, new IntConsumer() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda281
                @Override // java.util.function.IntConsumer
                public final void accept(int i4) {
                    SocialPage.this.m11148lambda$renderCoop$360$rustalkertsSocialPage(r2, optJSONArray2, optJSONArray, i4);
                }
            });
            LinearLayout splitScreen2 = splitScreen(side2.box, splitHead);
            final LinearLayout[] linearLayoutArr = {splitScreen2};
            fillCoopRooms(splitScreen2, optJSONArray2, optJSONArray);
            this.ui.postDelayed(this.coopPoll, 12000L);
        }
        if (this.mpAsk) {
            this.mpAsk = false;
            if (optJSONObject == null) {
                pickMpMode();
            }
        }
    }

    /* renamed from: lambda$renderCoop$357$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11145lambda$renderCoop$357$rustalkertsSocialPage(String str, JSONObject jSONObject) {
        coopAction(SocialApi.body("action", "invite", "to", str), "Приглашение отправлено — «" + jSONObject.optString("nick") + "» увидит его в «Отряде»");
    }

    /* renamed from: lambda$renderCoop$358$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11146lambda$renderCoop$358$rustalkertsSocialPage() {
        coopAction(SocialApi.body("action", "create", "open", Boolean.valueOf(this.coopOpen), "mode", this.host.coopMode(), "proto", 2), null);
    }

    /* renamed from: lambda$renderCoop$359$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11147lambda$renderCoop$359$rustalkertsSocialPage(TextView textView, View view) {
        boolean z = this.coopOpen;
        this.coopOpen = !z;
        textView.setText(!z ? "Для всех" : "По приглашению");
        restyleChip(textView, this.coopOpen);
    }

    /* renamed from: lambda$renderCoop$360$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11148lambda$renderCoop$360$rustalkertsSocialPage(LinearLayout[] linearLayoutArr, JSONArray jSONArray, JSONArray jSONArray2, int i) {
        this.coopSeg = i;
        fillCoopRooms(linearLayoutArr[0], jSONArray, jSONArray2);
    }

    private void fillCoopRooms(LinearLayout linearLayout, JSONArray jSONArray, JSONArray jSONArray2) {
        String str;
        clearList(linearLayout);
        boolean z = this.coopSeg == 1;
        if (z) {
            jSONArray = jSONArray2;
        }
        if (jSONArray == null || jSONArray.length() == 0) {
            if (z) {
                str = "Вас пока никто не позвал. Соберите свой отряд и позовите друзей.";
            } else {
                str = "Сейчас никто не ищет напарников — соберите отряд слева и позовите друзей.";
            }
            linearLayout.addView(empty(str));
        } else {
            SocialViews.Grid grid = new SocialViews.Grid(this.ctx, 172, px(112.0f));
            for (int i = 0; i < jSONArray.length(); i++) {
                grid.addView(coopRoomCard(jSONArray.optJSONObject(i), z));
            }
            linearLayout.addView(grid);
        }
        linearLayout.addView(text("Как начать: «Собрать отряд» слева → позвать друга (он должен быть у вас в друзьях и в эфире этой игры) → «В Зону» и загрузить сохранение — друг войдёт к вам. Отряд — это сюжет вместе; бои на сетевых картах — «Сетевая игра».", 11.5f, -7567756, false), wTop(12));
        linearLayout.addView(text(COOP_BETA, 10.5f, -7567756, false), wTop(8));
    }

    private View bigSquad(JSONObject jSONObject) {
        SocialViews.Grid grid = new SocialViews.Grid(this.ctx, 128, px(54.0f));
        JSONArray optJSONArray = jSONObject.optJSONArray("members");
        int length = (optJSONArray == null ? 0 : optJSONArray.length()) + 1;
        int optInt = jSONObject.optInt("max", 3);
        int i = 0;
        while (i < length) {
            JSONObject optJSONObject = i == 0 ? jSONObject.optJSONObject("host") : optJSONArray.optJSONObject(i - 1);
            if (optJSONObject != null) {
                LinearLayout linearLayout = new LinearLayout(this.ctx);
                linearLayout.setOrientation(0);
                linearLayout.setGravity(16);
                linearLayout.setBackground(new HubViews.Panel(this.ctx, false, -535094762, -401468912));
                linearLayout.setPadding(px(7.0f), px(5.0f), px(7.0f), px(5.0f));
                linearLayout.addView(SocialViews.avatarOf(this.ctx, 0, optJSONObject), new LinearLayout.LayoutParams(px(38.0f), px(38.0f)));
                LinearLayout linearLayout2 = new LinearLayout(this.ctx);
                linearLayout2.setOrientation(1);
                TextView text = text(optJSONObject.optString("nick"), 13.0f, -1186094, true);
                text.setSingleLine(true);
                text.setEllipsize(TextUtils.TruncateAt.END);
                linearLayout2.addView(text);
                TextView text2 = text(i == 0 ? "КОМАНДИР" : "БОЕЦ", 9.0f, i == 0 ? -1006284 : -11347768, true);
                text2.setLetterSpacing(0.16f);
                linearLayout2.addView(text2, wTop(2));
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
                layoutParams.leftMargin = px(7.0f);
                linearLayout.addView(linearLayout2, layoutParams);
                final String optString = optJSONObject.optString("id");
                linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda64
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        SocialPage.this.m10842lambda$bigSquad$362$rustalkertsSocialPage(optString, view);
                    }
                });
                pressable(linearLayout);
                grid.addView(linearLayout);
            }
            i++;
        }
        if (optInt > length) {
            int i2 = optInt - length;
            TextView text3 = text("+" + i2 + " " + SocialViews.plural(i2, "место", "места", "мест") + " свободно", 12.0f, -7567756, true);
            text3.setGravity(17);
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(855638016);
            gradientDrawable.setCornerRadius((float) px(4.0f));
            gradientDrawable.setStroke(px(1.0f), 587202559, (float) px(4.0f), (float) px(3.0f));
            text3.setBackground(gradientDrawable);
            grid.addView(text3);
        }
        return grid;
    }

    /* renamed from: lambda$bigSquad$362$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10842lambda$bigSquad$362$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda414
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10841lambda$bigSquad$361$rustalkertsSocialPage(str);
            }
        });
    }

    private void coopActions(Side side, final JSONObject jSONObject, final boolean z) {
        side.add(sideBtn("В Зону", true, 15.0f, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda258
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10965lambda$coopActions$363$rustalkertsSocialPage(jSONObject);
            }
        }), CHAT_PAGE, 8);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        if (z && CoopApi.dmMap(jSONObject.optString("mode")) == null) {
            boolean z2 = this.coopOpen;
            final TextView chip = chip(z2 ? "Для всех" : "По приглашению", z2, null);
            chip.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda259
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10966lambda$coopActions$365$rustalkertsSocialPage(chip, view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, px(30.0f));
            layoutParams.rightMargin = px(6.0f);
            linearLayout.addView(chip, layoutParams);
        }
        linearLayout.addView(sideBtn(z ? "Распустить" : "Выйти", false, 12.5f, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda260
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10968lambda$coopActions$367$rustalkertsSocialPage(z);
            }
        }), new LinearLayout.LayoutParams(0, px(34.0f), 1.0f));
        side.add(linearLayout, 0, TAB_CONTRACTS);
    }

    /* renamed from: lambda$coopActions$365$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10966lambda$coopActions$365$rustalkertsSocialPage(TextView textView, View view) {
        boolean z = this.coopOpen;
        this.coopOpen = !z;
        textView.setText(!z ? "Для всех" : "По приглашению");
        restyleChip(textView, this.coopOpen);
        call(true, "coop", SocialApi.body("action", "open", "open", Boolean.valueOf(this.coopOpen)), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda174
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.lambda$coopActions$364(reply);
            }
        });
    }

    /* renamed from: lambda$coopActions$367$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10968lambda$coopActions$367$rustalkertsSocialPage(final boolean z) {
        confirm(z ? "Распустить отряд? Бойцы вернутся в свои игры." : "Выйти из отряда?", z ? "Распустить" : "Выйти", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda412
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10967lambda$coopActions$366$rustalkertsSocialPage(z);
            }
        });
    }

    /* renamed from: lambda$coopActions$366$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10967lambda$coopActions$366$rustalkertsSocialPage(boolean z) {
        coopAction(SocialApi.body("action", "leave"), z ? "Отряд распущен" : "Вы вышли из отряда");
    }

    private View coopRoomCard(JSONObject jSONObject, boolean z) {
        String str;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        HubViews.Panel panel = new HubViews.Panel(this.ctx, false, -535094762, -401468912);
        if (z) {
            panel.tint(586196276);
        }
        linearLayout.setBackground(panel);
        linearLayout.setPadding(px(9.0f), px(8.0f), px(9.0f), px(8.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        JSONObject optJSONObject = jSONObject.optJSONObject("host");
        linearLayout2.addView(new SocialViews.Avatar(this.ctx, 0, optJSONObject == null ? 1 : optJSONObject.optInt("portrait", 1)), new LinearLayout.LayoutParams(px(40.0f), px(40.0f)));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        String[] mpMode = CoopApi.mpMode(jSONObject.optString("mode"));
        TextView text = text(optJSONObject == null ? "?" : optJSONObject.optString("nick"), 14.0f, -1186094, true);
        text.setSingleLine(true);
        text.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout3.addView(text);
        if (mpMode == null) {
            str = GameFiles.coopModeGs(jSONObject.optString("mode")) ? "ОТРЯД · «ГАНСЛИНГЕР»" : "ОТРЯД";
        } else {
            str = "БОЙ · " + GameFiles.mpTypeName(mpMode[0]);
        }
        TextView text2 = text(str.toUpperCase(SocialViews.RU) + " · " + jSONObject.optInt("size") + " ИЗ " + jSONObject.optInt("max", 3), 9.5f, z ? -1006284 : -11347768, true);
        text2.setLetterSpacing(0.08f);
        text2.setSingleLine(true);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout3.addView(text2, wTop(3));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.leftMargin = px(8.0f);
        linearLayout2.addView(linearLayout3, layoutParams);
        linearLayout.addView(linearLayout2);
        String optString = jSONObject.optString("levelName", "");
        if (mpMode != null) {
            optString = "карта «" + GameFiles.dmMapName(mpMode[1]) + "»";
        } else if (optString.isEmpty() || "null".equals(optString)) {
            optString = "ещё не в Зоне";
        }
        TextView text3 = text((z ? "зовёт вас · " : "") + optString, 11.0f, z ? -13702 : -7567756, z);
        text3.setSingleLine(true);
        text3.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout.addView(text3, wTop(TAB_CONTRACTS));
        final String optString2 = jSONObject.optString("id");
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(0);
        if (z) {
            linearLayout4.addView(sideBtn("Нет", false, 12.0f, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda466
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m10971lambda$coopRoomCard$368$rustalkertsSocialPage(optString2);
                }
            }), new LinearLayout.LayoutParams(px(52.0f), px(30.0f)));
        }
        SocialViews.Plate sideBtn = sideBtn("Вступить", true, 12.0f, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda467
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10973lambda$coopRoomCard$370$rustalkertsSocialPage(optString2);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, px(30.0f), 1.0f);
        if (z) {
            layoutParams2.leftMargin = px(6.0f);
        }
        linearLayout4.addView(sideBtn, layoutParams2);
        linearLayout.addView(linearLayout4, wTop(8));
        return linearLayout;
    }

    /* renamed from: lambda$coopRoomCard$368$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10971lambda$coopRoomCard$368$rustalkertsSocialPage(String str) {
        coopAction(SocialApi.body("action", "decline", "room", str), null);
    }

    /* renamed from: lambda$coopRoomCard$370$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10973lambda$coopRoomCard$370$rustalkertsSocialPage(String str) {
        call(true, "coop", SocialApi.body("action", "join", "room", str), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda366
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10972lambda$coopRoomCard$369$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$coopRoomCard$369$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10972lambda$coopRoomCard$369$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            toast(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), false);
            buildCoop();
            return;
        }
        JSONObject optJSONObject = reply.body.optJSONObject("room");
        if (optJSONObject != null && coopWaitsHost(optJSONObject)) {
            this.coopAutoStart = true;
            toast("Вы в отряде. Игра запустится сама, как только командир войдёт в Зону", true);
            buildCoop();
        } else if (optJSONObject != null) {
            m11237lambda$startCoopGame$374$rustalkertsSocialPage(optJSONObject);
        } else {
            buildCoop();
        }
    }

    private LinearLayout.LayoutParams rowLpTall() {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(62.0f));
        layoutParams.topMargin = px(5.0f);
        return layoutParams;
    }

    private View coopHero() {
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.addView(new SocialViews.Scene(this.ctx, "coop_banner"), new FrameLayout.LayoutParams(-1, -1));
        View view = new View(this.ctx);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-804780282, 1611138822, 526086}));
        frameLayout.addView(view, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(16);
        linearLayout.setPadding(px(18.0f), px(10.0f), px(18.0f), px(10.0f));
        TextView text = text("КООПЕРАТИВ · БЕТА-ТЕСТ · ДО 3 ИГРОКОВ", 10.5f, -1006284, true);
        text.setLetterSpacing(0.22f);
        linearLayout.addView(text);
        TextView text2 = text("СОВМЕСТНЫЙ ПОХОД", 24.0f, -1186094, true);
        text2.setLetterSpacing(0.08f);
        text2.setShadowLayer(px(8.0f), 0.0f, px(1.0f), -436207616);
        linearLayout.addView(text2);
        TextView text3 = text("Командир ведёт свою игру, бойцы входят к нему в Зону и идут рядом: общие враги, общая добыча, один сюжет.", 12.0f, -2568008, false);
        text3.setShadowLayer(px(6.0f), 0.0f, px(1.0f), -436207616);
        text3.setMaxWidth(px(380.0f));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.topMargin = px(4.0f);
        linearLayout.addView(text3, layoutParams);
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        return frameLayout;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v2, types: [android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r10v3, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r10v5 */
    /* JADX WARN: Type inference failed for: r10v6 */
    /* JADX WARN: Type inference failed for: r16v0, types: [ru.stalker.ts.SocialPage] */
    /* JADX WARN: Type inference failed for: r2v0, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r7v0 */
    /* JADX WARN: Type inference failed for: r7v1, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r7v7 */
    private View coopSquad(JSONObject jSONObject) {
        JSONObject optJSONObject;
        int i;
        int i2;
        ?? linearLayout = new LinearLayout(this.ctx);
        int i3 = 1;
        linearLayout.setOrientation(1);
        JSONArray optJSONArray = jSONObject.optJSONArray("members");
        int optInt = jSONObject.optInt("max", 3);
        int i4 = optInt <= 4 ? optInt : 4;
        ?? r7 = 0;
        int i5 = 0;
        boolean z = false;
        while (i5 < optInt) {
            int i6 = i5 % i4;
            ?? r10 = z;
            if (i6 == 0) {
                ?? linearLayout2 = new LinearLayout(this.ctx);
                linearLayout2.setOrientation(r7);
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, r7, 1.0f);
                if (i5 > 0) {
                    layoutParams.topMargin = px(8.0f);
                }
                linearLayout.addView(linearLayout2, layoutParams);
                r10 = linearLayout2;
            }
            if (i5 == 0) {
                optJSONObject = jSONObject.optJSONObject("host");
            } else {
                optJSONObject = (optJSONArray == null || (i = i5 + (-1)) >= optJSONArray.length()) ? null : optJSONArray.optJSONObject(i);
            }
            LinearLayout linearLayout3 = new LinearLayout(this.ctx);
            linearLayout3.setOrientation(i3);
            linearLayout3.setGravity(17);
            linearLayout3.setBackground(new HubViews.Panel(this.ctx, r7, -535094762, -401468912));
            linearLayout3.setPadding(px(6.0f), px(8.0f), px(6.0f), px(8.0f));
            if (optJSONObject != null) {
                linearLayout3.addView(SocialViews.avatarOf(this.ctx, 1, optJSONObject), new LinearLayout.LayoutParams(px(52.0f), px(52.0f)));
                TextView text = text(optJSONObject.optString("nick"), 13.5f, -1186094, true);
                text.setSingleLine(true);
                text.setEllipsize(TextUtils.TruncateAt.END);
                text.setPadding(0, px(5.0f), 0, 0);
                text.setGravity(1);
                linearLayout3.addView(text);
                TextView text2 = text(i5 == 0 ? "КОМАНДИР" : "БОЕЦ", 9.5f, i5 == 0 ? -1006284 : -11347768, true);
                text2.setLetterSpacing(0.18f);
                text2.setGravity(1);
                linearLayout3.addView(text2);
                final String optString = optJSONObject.optString("id");
                linearLayout3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda63
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        SocialPage.this.m10975lambda$coopSquad$372$rustalkertsSocialPage(optString, view);
                    }
                });
                pressable(linearLayout3);
                i2 = 1;
            } else {
                TextView text3 = text("+", 30.0f, 1726867154, false);
                i2 = 1;
                text3.setGravity(1);
                linearLayout3.addView(text3);
                TextView text4 = text("СВОБОДНО", 9.5f, -7567756, true);
                text4.setLetterSpacing(0.18f);
                text4.setGravity(1);
                linearLayout3.addView(text4);
                linearLayout3.setAlpha(0.6f);
            }
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -1, 1.0f);
            if (i6 > 0) {
                layoutParams2.leftMargin = px(8.0f);
            }
            r10.addView(linearLayout3, layoutParams2);
            i5++;
            r7 = 0;
            i3 = i2;
            z = r10;
        }
        return linearLayout;
    }

    /* renamed from: lambda$coopSquad$372$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10975lambda$coopSquad$372$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda158
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10974lambda$coopSquad$371$rustalkertsSocialPage(str);
            }
        });
    }

    private void coopAction(JSONObject jSONObject, final String str) {
        call(true, "coop", jSONObject, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda496
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10964lambda$coopAction$373$rustalkertsSocialPage(str, reply);
            }
        });
    }

    /* renamed from: lambda$coopAction$373$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10964lambda$coopAction$373$rustalkertsSocialPage(String str, ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            toast(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), false);
            return;
        }
        if (str != null) {
            toast(str, true);
        }
        buildCoop();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: startCoopGame, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public void m11237lambda$startCoopGame$374$rustalkertsSocialPage(final JSONObject jSONObject) {
        String dmMap = CoopApi.dmMap(jSONObject.optString("mode"));
        if (dmMap != null && !GameFiles.dmMapExists(this.host.gameDir(), dmMap) && this.host.gameDir() != null) {
            this.coopAutoStart = false;
            withMpMaps(Collections.singletonList(dmMap), new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda504
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11237lambda$startCoopGame$374$rustalkertsSocialPage(jSONObject);
                }
            });
            return;
        }
        if (coopWaitsHost(jSONObject)) {
            this.coopAutoStart = true;
            toast("Командир ещё не в Зоне — игра запустится сама, как только он загрузится", true);
            return;
        }
        this.coopAutoStart = false;
        Host host = this.host;
        JSONObject jSONObject2 = this.me;
        String startCoop = host.startCoop(jSONObject, jSONObject2 == null ? "" : jSONObject2.optString("nick"));
        if (startCoop != null) {
            toast(startCoop, false);
        }
    }

    private TextView coopLinkLine(final String str) {
        String coopLinkText = coopLinkText();
        long j = this.coopProbeMs;
        final TextView text = text(coopLinkText, 11.0f, (j == -1 || j > 300) ? -1529526 : -7567756, false);
        long elapsedRealtime = SystemClock.elapsedRealtime();
        if (this.coopProbeMs != -2 && elapsedRealtime - this.coopProbeAt <= 60000 && str.equals(this.coopProbeRelay)) {
            return text;
        }
        this.coopProbeAt = elapsedRealtime;
        this.coopProbeRelay = str;
        if (this.coopProbeMs == -2) {
            text.setText("Проверяем связь с сервером отряда…");
        }
        new Thread(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda154
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10970lambda$coopLinkLine$376$rustalkertsSocialPage(str, text);
            }
        }, "coop-probe").start();
        return text;
    }

    /* renamed from: lambda$coopLinkLine$376$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10970lambda$coopLinkLine$376$rustalkertsSocialPage(String str, final TextView textView) {
        final long probe = CoopTunnel.probe(str);
        this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda370
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10969lambda$coopLinkLine$375$rustalkertsSocialPage(probe, textView);
            }
        });
    }

    /* renamed from: lambda$coopLinkLine$375$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10969lambda$coopLinkLine$375$rustalkertsSocialPage(long j, TextView textView) {
        this.coopProbeMs = j;
        textView.setText(coopLinkText());
        textView.setTextColor((j == -1 || j > 300) ? -1529526 : -7567756);
    }

    private String coopLinkText() {
        long j = this.coopProbeMs;
        if (j == -2) {
            return "Проверяем связь с сервером отряда…";
        }
        String probeText = CoopTunnel.probeText(j);
        if (!Channel.on()) {
            return probeText;
        }
        return probeText + " Сейчас включено «Связь с сервером → Через Яндекс»: лаунчер и сообщество идут через Яндекс, а сама игра отрядом — напрямую.";
    }

    private static boolean coopWaitsHost(JSONObject jSONObject) {
        return ("host".equals(jSONObject.optString("role")) || !jSONObject.optBoolean("waitReady") || jSONObject.optBoolean("ready")) ? false : true;
    }

    /* renamed from: ru.stalker.ts.SocialPage$24, reason: invalid class name */
    class AnonymousClass24 implements WarPage.Bridge {
        AnonymousClass24() {
        }

        @Override // ru.stalker.ts.WarPage.Bridge
        public void get(String str, WarPage.Callback callback) {
            SocialPage socialPage = SocialPage.this;
            Objects.requireNonNull(callback);
            socialPage.call(false, str, null, new SocialPage$24$$ExternalSyntheticLambda0(callback));
        }

        @Override // ru.stalker.ts.WarPage.Bridge
        public void post(String str, JSONObject jSONObject, WarPage.Callback callback) {
            SocialPage socialPage = SocialPage.this;
            Objects.requireNonNull(callback);
            socialPage.call(true, str, jSONObject, new SocialPage$24$$ExternalSyntheticLambda0(callback));
        }

        @Override // ru.stalker.ts.WarPage.Bridge
        public void startRoom(JSONObject jSONObject) {
            SocialPage.this.m11237lambda$startCoopGame$374$rustalkertsSocialPage(jSONObject);
        }

        @Override // ru.stalker.ts.WarPage.Bridge
        public void show(View view) {
            FrameLayout panel = SocialPage.this.panel();
            panel.addView(view, new FrameLayout.LayoutParams(-1, -1));
            SocialPage.this.setScreen(panel);
        }

        @Override // ru.stalker.ts.WarPage.Bridge
        public void loading(String str) {
            SocialPage.this.setLoading(str);
        }

        @Override // ru.stalker.ts.WarPage.Bridge
        public void error(String str, Runnable runnable) {
            SocialPage.this.setError(str, runnable);
        }

        @Override // ru.stalker.ts.WarPage.Bridge
        public void go(Runnable runnable) {
            SocialPage.this.go(runnable);
        }

        @Override // ru.stalker.ts.WarPage.Bridge
        public String me() {
            return SocialPage.this.me != null ? SocialPage.this.me.optString("id") : SocialApi.id(SocialPage.this.ctx);
        }

        @Override // ru.stalker.ts.WarPage.Bridge
        public void toast(String str) {
            SocialPage.this.toast(str, true);
        }

        @Override // ru.stalker.ts.WarPage.Bridge
        public JSONObject myClan() {
            if (SocialPage.this.me != null) {
                return SocialPage.this.me.optJSONObject("clan");
            }
            return null;
        }

        /* renamed from: lambda$openClan$0$ru-stalker-ts-SocialPage$24, reason: not valid java name */
        /* synthetic */ void m11263lambda$openClan$0$rustalkertsSocialPage$24(String str) {
            SocialPage.this.m11248lambda$warCard$420$rustalkertsSocialPage(str);
        }

        @Override // ru.stalker.ts.WarPage.Bridge
        public void openClan(final String str) {
            SocialPage.this.go(new Runnable() { // from class: ru.stalker.ts.SocialPage$24$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.AnonymousClass24.this.m11263lambda$openClan$0$rustalkertsSocialPage$24(str);
                }
            });
        }
    }

    private WarPage war() {
        if (this.warPage == null) {
            this.warPage = new WarPage(this.ctx, new AnonymousClass24());
        }
        return this.warPage;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildOnlineWar() {
        war().open();
    }

    private void battleChallenge(String str, String str2) {
        war().challenge(str, str2, null, false);
    }

    private SharedPreferences uiPrefs() {
        return this.ctx.getSharedPreferences("social_ui", 0);
    }

    private int clanBadge() {
        int i = uiPrefs().getInt("clan_badge_seen", 0);
        int i2 = this.badgeClan;
        if (i2 < i) {
            uiPrefs().edit().putInt("clan_badge_seen", i2).apply();
            i = i2;
        }
        return Math.max(0, this.badgeClan - i);
    }

    private void clanBadgeSeen() {
        uiPrefs().edit().putInt("clan_badge_seen", this.badgeClan).apply();
        this.tabs.badges[4] = clanBadge() + chatBadge();
        this.tabs.invalidate();
        this.host.badge(this.badgeFriends + this.badgeGifts + clanBadge() + this.badgeContracts + chatBadge());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildClans() {
        this.tab = 4;
        clanBadgeSeen();
        JSONObject jSONObject = this.me;
        JSONObject optJSONObject = jSONObject == null ? null : jSONObject.optJSONObject("clan");
        if (optJSONObject != null) {
            m11248lambda$warCard$420$rustalkertsSocialPage(optJSONObject.optString("id"));
        } else {
            buildClanList();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildClanList() {
        String str;
        this.tab = 4;
        setLoading("Собираю кланы…");
        String str2 = this.clanQuery;
        if (str2.length() >= 2) {
            str = "clans?q=" + SocialApi.q(str2);
        } else {
            str = "clans";
        }
        call(false, str, null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda448
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10857lambda$buildClanList$377$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$buildClanList$377$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10857lambda$buildClanList$377$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            setError(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), new SocialPage$$ExternalSyntheticLambda35(this));
        } else {
            renderClanList(reply.body.optJSONArray("list"));
        }
    }

    private void renderClanList(JSONArray jSONArray) {
        int i;
        int i2;
        String str;
        final List<JSONObject> arrayList = new ArrayList<>();
        if (jSONArray != null) {
            int i3 = 0;
            int i4 = 0;
            for (int i5 = 0; i5 < jSONArray.length(); i5++) {
                JSONObject optJSONObject = jSONArray.optJSONObject(i5);
                if (optJSONObject != null) {
                    arrayList.add(optJSONObject);
                    i3 += optJSONObject.optInt("online");
                    i4 += optJSONObject.optInt("playing");
                }
            }
            i = i3;
            i2 = i4;
        } else {
            i = 0;
            i2 = 0;
        }
        ArrayList arrayList2 = new ArrayList(arrayList);
        Collections.sort(arrayList2, new Comparator() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda439
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                int compare;
                compare = Double.compare(((JSONObject) obj2).optDouble("xp", 0.0d), ((JSONObject) obj).optDouble("xp", 0.0d));
                return compare;
            }
        });
        final Map<String, Integer> hashMap = new HashMap<>();
        int i6 = 0;
        while (i6 < arrayList2.size()) {
            String optString = ((JSONObject) arrayList2.get(i6)).optString("id");
            i6++;
            hashMap.put(optString, Integer.valueOf(i6));
        }
        final Map<String, Integer> hashMap2 = new HashMap<>();
        JSONObject jSONObject = this.terrData;
        JSONArray optJSONArray = jSONObject == null ? null : jSONObject.optJSONArray("list");
        if (optJSONArray != null) {
            for (int i7 = 0; i7 < optJSONArray.length(); i7++) {
                JSONObject optJSONObject2 = optJSONArray.optJSONObject(i7) == null ? null : optJSONArray.optJSONObject(i7).optJSONObject("owner");
                if (optJSONObject2 != null) {
                    hashMap2.merge(optJSONObject2.optString("tag"), 1, new ru.stalker.anomaly.SocialPage$$ExternalSyntheticLambda231());
                }
            }
        }
        JSONObject jSONObject2 = this.me;
        final JSONObject optJSONObject3 = jSONObject2 != null ? jSONObject2.optJSONObject("clan") : null;
        boolean z = this.clanQuery.length() >= 2;
        String str2 = optJSONObject3 != null ? "Ваш клан [" + optJSONObject3.optString("tag") + "]" : "Найдите своих";
        if (optJSONObject3 != null) {
            str = "Смотрите соперников: нажмите на клан — войны, состав, схрон, вызов на битву";
        } else {
            str = "Вступите в клан или соберите свой: территории на карте, войны, общая казна и схрон";
        }
        Side side = new Side("sc_hero_clans", "Кланы и войны", str2, str);
        side.add(statStrip(new String[][]{new String[]{String.valueOf(arrayList.size()), z ? "найдено" : "кланов"}, new String[]{String.valueOf(i), "в сети"}, new String[]{String.valueOf(i2), "в игре"}}, new int[]{-1186094, i > 0 ? -9708437 : -7567756, i2 <= 0 ? -7567756 : -9708437}), 0, 8);
        side.add(sideBtn(optJSONObject3 != null ? "Мой клан" : "Создать клан", true, 14.0f, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda440
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11135lambda$renderClanList$382$rustalkertsSocialPage(optJSONObject3);
            }
        }), CHAT_PAGE, 8);
        side.add(sideBtn("Война кланов: земли и рейтинг  ›", false, 12.0f, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda441
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11136lambda$renderClanList$383$rustalkertsSocialPage();
            }
        }), 34, TAB_CONTRACTS);
        LinearLayout splitHead = splitHead(z ? "Поиск" : "Кланы Зоны", String.valueOf(arrayList.size()));
        final EditText field = field("Тег или название", this.clanQuery, 24, false);
        field.setTextSize(2, 12.0f);
        field.setPadding(px(10.0f), 0, px(10.0f), 0);
        field.setImeOptions(3);
        field.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda442
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i8, KeyEvent keyEvent) {
                return SocialPage.this.m11137lambda$renderClanList$384$rustalkertsSocialPage(field, textView, i8, keyEvent);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(150.0f), px(30.0f));
        layoutParams.rightMargin = px(8.0f);
        splitHead.addView(field, layoutParams);
        segments(splitHead, new String[]{"Все", "В сети", "Открытые"}, this.clanSeg, new IntConsumer() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda443
            @Override // java.util.function.IntConsumer
            public final void accept(int i8) {
                SocialPage.this.m11138lambda$renderClanList$385$rustalkertsSocialPage(r2, arrayList, hashMap, hashMap2, i8);
            }
        });
        LinearLayout splitScreen = splitScreen(side.box, splitHead);
        final LinearLayout[] linearLayoutArr = {splitScreen};
        fillClans(splitScreen, arrayList, hashMap, hashMap2);
    }

    /* renamed from: lambda$renderClanList$382$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11135lambda$renderClanList$382$rustalkertsSocialPage(JSONObject jSONObject) {
        if (jSONObject != null) {
            final String optString = jSONObject.optString("id");
            go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda283
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11132lambda$renderClanList$379$rustalkertsSocialPage(optString);
                }
            });
        } else if (this.me != null) {
            go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda285
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11134lambda$renderClanList$381$rustalkertsSocialPage();
                }
            });
        } else {
            toast("Сначала создайте сталкера", false);
            go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda284
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11133lambda$renderClanList$380$rustalkertsSocialPage();
                }
            });
        }
    }

    /* renamed from: lambda$renderClanList$380$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11133lambda$renderClanList$380$rustalkertsSocialPage() {
        buildEditor(true);
    }

    /* renamed from: lambda$renderClanList$381$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11134lambda$renderClanList$381$rustalkertsSocialPage() {
        m11126lambda$renderClan$392$rustalkertsSocialPage(null);
    }

    /* renamed from: lambda$renderClanList$383$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11136lambda$renderClanList$383$rustalkertsSocialPage() {
        go(new SocialPage$$ExternalSyntheticLambda104(this));
    }

    /* renamed from: lambda$renderClanList$384$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ boolean m11137lambda$renderClanList$384$rustalkertsSocialPage(EditText editText, TextView textView, int i, KeyEvent keyEvent) {
        this.clanQuery = editText.getText().toString().trim();
        hideKeyboard();
        buildClanList();
        return true;
    }

    /* renamed from: lambda$renderClanList$385$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11138lambda$renderClanList$385$rustalkertsSocialPage(LinearLayout[] linearLayoutArr, List list, Map map, Map map2, int i) {
        this.clanSeg = i;
        fillClans(linearLayoutArr[0], list, map, map2);
    }

    private void fillClans(LinearLayout linearLayout, List<JSONObject> list, Map<String, Integer> map, Map<String, Integer> map2) {
        String str;
        clearList(linearLayout);
        SocialViews.Grid grid = new SocialViews.Grid(this.ctx, 172, px(118.0f));
        for (JSONObject jSONObject : list) {
            if (this.clanSeg != 1 || jSONObject.optInt("online") != 0) {
                if (this.clanSeg != 2 || jSONObject.optBoolean("open")) {
                    Integer num = map.get(jSONObject.optString("id"));
                    Integer num2 = map2.get(jSONObject.optString("tag"));
                    grid.addView(clanCard(jSONObject, num == null ? 0 : num.intValue(), num2 != null ? num2.intValue() : 0));
                }
            }
        }
        if (grid.getChildCount() > 0) {
            linearLayout.addView(grid);
            return;
        }
        if (this.clanQuery.length() >= 2) {
            str = "Кланов по запросу «" + this.clanQuery + "» нет";
        } else {
            int i = this.clanSeg;
            if (i == 1) {
                str = "Сейчас ни в одном клане никого нет в сети";
            } else {
                str = i == 2 ? "Кланов со свободным входом нет — подайте заявку" : "Кланов пока нет — станьте первым лидером";
            }
        }
        linearLayout.addView(empty(str));
    }

    private View clanCard(JSONObject jSONObject, int i, int i2) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        HubViews.Panel panel = new HubViews.Panel(this.ctx, false, -535094762, -401468912);
        JSONObject jSONObject2 = this.me;
        JSONObject optJSONObject = jSONObject2 == null ? null : jSONObject2.optJSONObject("clan");
        if (optJSONObject != null && optJSONObject.optString("id").equals(jSONObject.optString("id"))) {
            panel.tint(586196276);
        }
        linearLayout.setBackground(panel);
        linearLayout.setPadding(px(9.0f), px(7.0f), px(9.0f), px(7.0f));
        int clanColor = SocialArt.clanColor(jSONObject.optInt("color"));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.addView(new SocialViews.Hex(this.ctx, jSONObject.optInt("emblem"), jSONObject.optInt("color")), new LinearLayout.LayoutParams(px(36.0f), px(42.0f)));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        TextView text = text(("[" + jSONObject.optString("tag") + "] · " + jSONObject.optString("rank", "отряд")).toUpperCase(SocialViews.RU), 9.5f, clanColor, true);
        text.setLetterSpacing(0.08f);
        text.setSingleLine(true);
        text.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout3.addView(text);
        TextView text2 = text(jSONObject.optString("name"), 15.0f, -1186094, true);
        text2.setSingleLine(true);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout3.addView(text2, wTop(1));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.leftMargin = px(8.0f);
        linearLayout2.addView(linearLayout3, layoutParams);
        if (i > 0 && this.clanQuery.length() < 2) {
            linearLayout2.addView(text("#" + i, 12.0f, i <= 3 ? -13702 : -7567756, true), lpLeft(4));
        }
        linearLayout.addView(linearLayout2);
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(0);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(1711276032);
        gradientDrawable.setCornerRadius(px(3.0f));
        linearLayout4.setBackground(gradientDrawable);
        linearLayout4.setPadding(0, px(3.0f), 0, px(3.0f));
        int optInt = jSONObject.optInt("online");
        linearLayout4.addView(miniStat(String.valueOf(jSONObject.optInt("members")), "бойцов", -1186094, 13.0f), new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout4.addView(miniStat(String.valueOf(optInt), "в сети", optInt > 0 ? -9708437 : -7567756, 13.0f), new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout4.addView(miniStat(String.valueOf(jSONObject.optInt("level", 1)), "уровень", -13702, 13.0f), new LinearLayout.LayoutParams(0, -2, 1.0f));
        if (i2 > 0) {
            linearLayout4.addView(miniStat(String.valueOf(i2), "земли", -11347768, 13.0f), new LinearLayout.LayoutParams(0, -2, 1.0f));
        }
        linearLayout.addView(linearLayout4, wTop(TAB_CONTRACTS));
        TextView text3 = text("лидер " + jSONObject.optString("leader") + (jSONObject.optBoolean("open") ? " · вход свободный" : " · по заявкам"), 10.5f, -7567756, false);
        text3.setSingleLine(true);
        text3.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout.addView(text3, wTop(5));
        final String optString = jSONObject.optString("id");
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda244
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10953lambda$clanCard$387$rustalkertsSocialPage(optString, view);
            }
        });
        pressable(linearLayout);
        return linearLayout;
    }

    /* renamed from: lambda$clanCard$387$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10953lambda$clanCard$387$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda507
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10952lambda$clanCard$386$rustalkertsSocialPage(str);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: buildClan, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public void m11248lambda$warCard$420$rustalkertsSocialPage(final String str) {
        String str2;
        setLoading("Связь с кланом…");
        JSONObject jSONObject = this.me;
        if (jSONObject != null) {
            str2 = "&me=" + jSONObject.optString("id");
        } else {
            str2 = "";
        }
        call(false, "clan?c=" + str + str2, null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda334
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10844lambda$buildClan$389$rustalkertsSocialPage(str, reply);
            }
        });
    }

    /* renamed from: lambda$buildClan$389$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10844lambda$buildClan$389$rustalkertsSocialPage(final String str, ShopApi.Reply reply) {
        if (reply != null && reply.ok()) {
            renderClan(reply.body);
        } else if (reply == null || reply.code != 404) {
            setError(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m10843lambda$buildClan$388$rustalkertsSocialPage(str);
                }
            });
        } else {
            buildClanList();
        }
    }

    private void renderClan(final JSONObject jSONObject) {
        String str;
        String str2;
        final JSONObject optJSONObject = jSONObject.optJSONObject("clan");
        if (optJSONObject == null) {
            return;
        }
        final String optString = optJSONObject.optString("id");
        if (!optString.equals(this.clanTabId)) {
            this.clanTabId = optString;
            this.clanTab = 0;
        }
        final String optString2 = jSONObject.isNull("myRole") ? null : jSONObject.optString("myRole", null);
        boolean z = "leader".equals(optString2) || "officer".equals(optString2);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.addView(new ClanBanner(optJSONObject), new LinearLayout.LayoutParams(-1, 0, 1.0f));
        SocialViews.Grid grid = new SocialViews.Grid(this.ctx, 80, px(34.0f));
        grid.fixedCols = 2;
        grid.gap = px(6.0f);
        if (optString2 == null) {
            JSONObject jSONObject2 = this.me;
            if (jSONObject2 == null || jSONObject2.optJSONObject("clan") == null) {
                final boolean optBoolean = jSONObject.optBoolean("requested");
                if (optBoolean) {
                    str2 = "Заявка подана";
                } else {
                    str2 = optJSONObject.optBoolean("open") ? "Вступить" : "Подать заявку";
                }
                grid.addView(sideBtn(str2, !optBoolean, 12.5f, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda120
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m11125lambda$renderClan$391$rustalkertsSocialPage(optBoolean, optString);
                    }
                }));
            }
        } else if ("leader".equals(optString2)) {
            grid.addView(sideBtn("Настроить", true, 12.5f, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda121
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11127lambda$renderClan$393$rustalkertsSocialPage(optJSONObject);
                }
            }));
            grid.addView(sideBtn("Позвать", false, 12.5f, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda122
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.inviteToClan();
                }
            }));
        } else {
            if (z) {
                grid.addView(sideBtn("Позвать", false, 12.5f, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda122
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.inviteToClan();
                    }
                }));
            }
            grid.addView(sideBtn("Покинуть", false, 12.5f, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda123
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11129lambda$renderClan$395$rustalkertsSocialPage(optJSONObject);
                }
            }));
        }
        grid.addView(sideBtn("Все кланы", false, 12.5f, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda124
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11130lambda$renderClan$396$rustalkertsSocialPage();
            }
        }));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(6.0f);
        linearLayout.addView(grid, layoutParams);
        JSONArray optJSONArray = jSONObject.optJSONArray("requests");
        JSONArray optJSONArray2 = jSONObject.optJSONArray("members");
        int length = (!z || optJSONArray == null) ? 0 : optJSONArray.length();
        LinearLayout splitHead = splitHead("Штаб клана", null);
        final LinearLayout[] linearLayoutArr = new LinearLayout[1];
        int length2 = optJSONArray2 == null ? 0 : optJSONArray2.length();
        if (length > 0) {
            str = " · заявки " + length;
        } else {
            str = "";
        }
        final boolean z2 = z;
        segments(splitHead, new String[]{"Обзор", "Состав " + length2 + str, "Схрон", "Журнал"}, this.clanTab, new IntConsumer() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda125
            @Override // java.util.function.IntConsumer
            public final void accept(int i) {
                SocialPage.this.m11131lambda$renderClan$397$rustalkertsSocialPage(linearLayoutArr, jSONObject, optString, optString2, z2, i);
            }
        });
        LinearLayout splitScreen = splitScreen(linearLayout, splitHead);
        linearLayoutArr[0] = splitScreen;
        fillClan(splitScreen, jSONObject, optString, optString2, z2);
    }

    /* renamed from: lambda$renderClan$390$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11124lambda$renderClan$390$rustalkertsSocialPage() {
        buildEditor(true);
    }

    /* renamed from: lambda$renderClan$391$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11125lambda$renderClan$391$rustalkertsSocialPage(boolean z, String str) {
        if (this.me != null) {
            clanAction(SocialApi.body("action", z ? "cancel" : "join", "c", str), z ? "Заявка отозвана" : null);
        } else {
            toast("Сначала создайте сталкера", false);
            go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda162
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11124lambda$renderClan$390$rustalkertsSocialPage();
                }
            });
        }
    }

    /* renamed from: lambda$renderClan$393$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11127lambda$renderClan$393$rustalkertsSocialPage(final JSONObject jSONObject) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda444
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11126lambda$renderClan$392$rustalkertsSocialPage(jSONObject);
            }
        });
    }

    /* renamed from: lambda$renderClan$395$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11129lambda$renderClan$395$rustalkertsSocialPage(JSONObject jSONObject) {
        confirm("Покинуть клан «" + jSONObject.optString("name") + "»?", "Покинуть", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda340
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11128lambda$renderClan$394$rustalkertsSocialPage();
            }
        });
    }

    /* renamed from: lambda$renderClan$394$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11128lambda$renderClan$394$rustalkertsSocialPage() {
        clanAction(SocialApi.body("action", "leave"), "Вы покинули клан");
    }

    /* renamed from: lambda$renderClan$396$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11130lambda$renderClan$396$rustalkertsSocialPage() {
        go(new SocialPage$$ExternalSyntheticLambda35(this));
    }

    /* renamed from: lambda$renderClan$397$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11131lambda$renderClan$397$rustalkertsSocialPage(LinearLayout[] linearLayoutArr, JSONObject jSONObject, String str, String str2, boolean z, int i) {
        this.clanTab = i;
        fillClan(linearLayoutArr[0], jSONObject, str, str2, z);
    }

    private void fillClan(LinearLayout linearLayout, JSONObject jSONObject, String str, String str2, boolean z) {
        clearList(linearLayout);
        JSONObject optJSONObject = jSONObject.optJSONObject("clan");
        int i = this.clanTab;
        if (i == 1) {
            JSONArray optJSONArray = jSONObject.optJSONArray("requests");
            if (z && optJSONArray != null && optJSONArray.length() > 0) {
                linearLayout.addView(header("Заявки", String.valueOf(optJSONArray.length())));
                SocialViews.Grid grid = new SocialViews.Grid(this.ctx, 260, px(56.0f));
                for (int i2 = 0; i2 < optJSONArray.length(); i2++) {
                    JSONObject optJSONObject2 = optJSONArray.optJSONObject(i2);
                    final String optString = optJSONObject2.optString("id");
                    View personRow = personRow(optJSONObject2, "Принять", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda463
                        @Override // java.lang.Runnable
                        public final void run() {
                            SocialPage.this.m10983lambda$fillClan$398$rustalkertsSocialPage(optString);
                        }
                    });
                    if (personRow instanceof LinearLayout) {
                        SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "✕", false);
                        plate.textDp = 14.0f;
                        plate.setContentDescription("Отклонить заявку");
                        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda464
                            @Override // android.view.View.OnClickListener
                            public final void onClick(View view) {
                                SocialPage.this.m10984lambda$fillClan$399$rustalkertsSocialPage(optString, view);
                            }
                        });
                        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(34.0f), px(34.0f));
                        layoutParams.leftMargin = px(6.0f);
                        ((LinearLayout) personRow).addView(plate, layoutParams);
                    }
                    grid.addView(personRow);
                }
                linearLayout.addView(grid, gridLp());
            }
            JSONArray optJSONArray2 = jSONObject.optJSONArray("members");
            int length = optJSONArray2 == null ? 0 : optJSONArray2.length();
            linearLayout.addView(header("Состав", length + " / " + optJSONObject.optInt("max", 100)));
            SocialViews.Grid grid2 = new SocialViews.Grid(this.ctx, 172, px(62.0f));
            if (optJSONArray2 != null) {
                for (int i3 = 0; i3 < optJSONArray2.length(); i3++) {
                    grid2.addView(memberCard(optJSONArray2.optJSONObject(i3), str2));
                }
            }
            linearLayout.addView(grid2, gridLp());
            return;
        }
        if (i == 2) {
            addClanBase(linearLayout, jSONObject, str, z);
            addClanLeague(linearLayout, jSONObject, str);
            addClanTokens(linearLayout, jSONObject, str);
            if (linearLayout.getChildCount() == 0) {
                linearLayout.addView(empty("Сведений о схроне клана пока нет"));
                return;
            }
            return;
        }
        if (i == 3) {
            if (str2 != null) {
                addClanBoard(linearLayout, jSONObject, z);
            }
            addClanLog(linearLayout, jSONObject);
            if (linearLayout.getChildCount() == 0) {
                linearLayout.addView(empty("Журнал пока пуст — здесь появятся войны, территории, цели недели и новые бойцы"));
                return;
            }
            return;
        }
        if (str2 != null) {
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, px(66.0f));
            layoutParams2.bottomMargin = px(6.0f);
            linearLayout.addView(clanChatCard(optJSONObject), layoutParams2);
        }
        addClanWarSection(linearLayout, jSONObject, str, str2);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout3.setOrientation(1);
        addClanGoal(linearLayout2, jSONObject);
        addClanTerritories(linearLayout3, jSONObject);
        if (linearLayout2.getChildCount() == 0) {
            linearLayout.addView(linearLayout3);
            return;
        }
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(0);
        linearLayout4.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams3.leftMargin = px(12.0f);
        linearLayout4.addView(linearLayout3, layoutParams3);
        linearLayout.addView(linearLayout4);
    }

    /* renamed from: lambda$fillClan$398$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10983lambda$fillClan$398$rustalkertsSocialPage(String str) {
        clanAction(SocialApi.body("action", "accept", "target", str), "Принят в клан");
    }

    /* renamed from: lambda$fillClan$399$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10984lambda$fillClan$399$rustalkertsSocialPage(String str, View view) {
        clanAction(SocialApi.body("action", "decline", "target", str), "Заявка отклонена");
    }

    /* renamed from: lambda$new$400$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11080lambda$new$400$rustalkertsSocialPage() {
        if (this.visible && this.seq == this.chatSeq) {
            loadChat(1);
        }
    }

    private static long parseId(String str) {
        if (str == null) {
            return 0L;
        }
        try {
            return Long.parseLong(str);
        } catch (NumberFormatException unused) {
            return 0L;
        }
    }

    private SharedPreferences chatPrefs() {
        return this.ctx.getSharedPreferences("social_chat_ts", 0);
    }

    private boolean chatUnread() {
        long parseId = parseId(this.chatTop);
        return parseId > 0 && parseId > chatPrefs().getLong("read", 0L);
    }

    private int chatBadge() {
        return chatUnread() ? 1 : 0;
    }

    private void chatRead(long j) {
        if (j <= chatPrefs().getLong("read", 0L)) {
            return;
        }
        chatPrefs().edit().putLong("read", j).apply();
        this.tabs.badges[4] = clanBadge() + chatBadge();
        this.tabs.invalidate();
        this.top.invalidate();
        this.host.badge(this.badgeFriends + this.badgeGifts + clanBadge() + this.badgeContracts + chatBadge());
    }

    private View clanChatCard(final JSONObject jSONObject) {
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.addView(new SocialViews.Scene(this.ctx, "chat"), new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(px(12.0f), px(8.0f), px(14.0f), px(8.0f));
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_ti_chat));
        linearLayout.addView(imageView, new LinearLayout.LayoutParams(px(46.0f), px(46.0f)));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        final TextView text = text("ЧАТ КЛАНА", 15.0f, -1186094, true);
        text.setLetterSpacing(0.18f);
        text.setShadowLayer(px(6.0f), 0.0f, px(1.0f), -436207616);
        linearLayout3.addView(text);
        if (chatUnread()) {
            TextView text2 = text("НОВОЕ", 9.5f, -1, true);
            text2.setLetterSpacing(0.14f);
            text2.setPadding(px(7.0f), px(2.0f), px(7.0f), px(2.0f));
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(-1748161);
            gradientDrawable.setCornerRadius(px(8.0f));
            text2.setBackground(gradientDrawable);
            linearLayout3.addView(text2, lpLeft(8));
        }
        linearLayout2.addView(linearLayout3);
        final TextView text3 = text("Свои на связи во всех трёх играх — пишите", 12.0f, -2568008, false);
        text3.setSingleLine(true);
        text3.setEllipsize(TextUtils.TruncateAt.END);
        text3.setShadowLayer(px(5.0f), 0.0f, px(1.0f), -436207616);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(3.0f);
        linearLayout2.addView(text3, layoutParams);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams2.leftMargin = px(10.0f);
        linearLayout.addView(linearLayout2, layoutParams2);
        TextView text4 = text("›", 30.0f, -1006284, true);
        text4.setShadowLayer(px(6.0f), 0.0f, 0.0f, -1712282316);
        linearLayout.addView(text4, lpLeft(8));
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setCornerRadius(px(6.0f));
        gradientDrawable2.setStroke(px(1.0f), -2131712716);
        frameLayout.setForeground(gradientDrawable2);
        pressable(frameLayout);
        frameLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda410
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10955lambda$clanChatCard$402$rustalkertsSocialPage(jSONObject, view);
            }
        });
        if (this.me != null) {
            this.ui.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda411
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m10956lambda$clanChatCard$404$rustalkertsSocialPage(text3, text);
                }
            });
        }
        return frameLayout;
    }

    /* renamed from: lambda$clanChatCard$402$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10955lambda$clanChatCard$402$rustalkertsSocialPage(final JSONObject jSONObject, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda407
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10954lambda$clanChatCard$401$rustalkertsSocialPage(jSONObject);
            }
        });
    }

    /* renamed from: lambda$clanChatCard$404$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10956lambda$clanChatCard$404$rustalkertsSocialPage(final TextView textView, final TextView textView2) {
        call(false, "clan/chat?me=" + this.me.optString("id") + "&n=1", null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda216
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.lambda$clanChatCard$403(textView, textView2, reply);
            }
        });
    }

    static /* synthetic */ void lambda$clanChatCard$403(TextView textView, TextView textView2, ShopApi.Reply reply) {
        String str;
        if (reply == null || !reply.ok()) {
            return;
        }
        JSONArray optJSONArray = reply.body.optJSONArray("messages");
        int optInt = reply.body.optInt("online");
        if (optJSONArray == null || optJSONArray.length() == 0) {
            str = null;
        } else {
            str = optJSONArray.optJSONObject(optJSONArray.length() - 1).optString("nick") + ": " + optJSONArray.optJSONObject(optJSONArray.length() - 1).optString("text");
        }
        if (str == null) {
            str = "В эфире тихо — напишите первым";
        }
        textView.setText(str);
        if (optInt > 0) {
            textView2.setText("ЧАТ КЛАНА  ·  в сети " + optInt);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: buildClanChat, reason: merged with bridge method [inline-methods] */
    public void m10954lambda$clanChatCard$401$rustalkertsSocialPage(JSONObject jSONObject) {
        this.chatMsgs.clear();
        this.chatLast = 0L;
        this.chatFirst = 0L;
        this.chatMore = false;
        FrameLayout panel = panel();
        panel.addView(new SocialViews.Scene(this.ctx, "chat"), new FrameLayout.LayoutParams(-1, -1));
        View view = new View(this.ctx);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-1341651194, -435681530, -234354938}));
        panel.addView(view, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(px(4.0f), px(2.0f), px(4.0f), 0);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.addView(new SocialViews.Hex(this.ctx, jSONObject.optInt("emblem"), jSONObject.optInt("color")), new LinearLayout.LayoutParams(px(34.0f), px(40.0f)));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        TextView text = text("ЧАТ КЛАНА", 15.0f, -1186094, true);
        text.setLetterSpacing(0.18f);
        linearLayout3.addView(text);
        TextView text2 = text("[" + jSONObject.optString("tag") + "] " + jSONObject.optString("name") + " · видят только свои", 11.0f, -1006284, true);
        text2.setLetterSpacing(0.06f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.topMargin = px(2.0f);
        linearLayout3.addView(text2, layoutParams);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams2.leftMargin = px(10.0f);
        linearLayout2.addView(linearLayout3, layoutParams2);
        TextView text3 = text("", 11.5f, -9708437, true);
        this.chatOnline = text3;
        text3.setLetterSpacing(0.06f);
        linearLayout2.addView(this.chatOnline);
        linearLayout.addView(linearLayout2);
        View view2 = new View(this.ctx);
        view2.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-2131712716, 821077300, 15770932}));
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, px(1.0f));
        layoutParams3.topMargin = px(7.0f);
        linearLayout.addView(view2, layoutParams3);
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        this.chatList = linearLayout4;
        linearLayout4.setOrientation(1);
        this.chatList.setPadding(0, px(4.0f), 0, px(4.0f));
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        this.chatPinBar = linearLayout5;
        linearLayout5.setOrientation(1);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams4.topMargin = px(4.0f);
        linearLayout.addView(this.chatPinBar, layoutParams4);
        ScrollView scroll = scroll(this.chatList);
        this.chatScroll = scroll;
        linearLayout.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        LinearLayout linearLayout6 = new LinearLayout(this.ctx);
        linearLayout6.setOrientation(0);
        linearLayout6.setGravity(16);
        final EditText field = field("Сообщение клану…", "", 500, false);
        field.setImeOptions(4);
        linearLayout6.addView(field, new LinearLayout.LayoutParams(0, px(44.0f), 1.0f));
        final SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Отправить", true);
        plate.textDp = 13.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda138
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                SocialPage.this.m10845lambda$buildClanChat$405$rustalkertsSocialPage(field, plate, view3);
            }
        });
        field.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda139
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return SocialPage.this.m10846lambda$buildClanChat$406$rustalkertsSocialPage(field, plate, textView, i, keyEvent);
            }
        });
        linearLayout6.addView(plate, lpLeftSized(8, 140, 42));
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams5.topMargin = px(4.0f);
        linearLayout.addView(linearLayout6, layoutParams5);
        panel.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        setScreen(panel);
        this.chatSeq = this.seq;
        chatState("Связь с кланом…", null);
        loadChat(0);
    }

    /* renamed from: lambda$buildClanChat$405$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10845lambda$buildClanChat$405$rustalkertsSocialPage(EditText editText, SocialViews.Plate plate, View view) {
        sendChat(editText, plate);
    }

    /* renamed from: lambda$buildClanChat$406$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ boolean m10846lambda$buildClanChat$406$rustalkertsSocialPage(EditText editText, SocialViews.Plate plate, TextView textView, int i, KeyEvent keyEvent) {
        if (i != 4) {
            return false;
        }
        sendChat(editText, plate);
        return true;
    }

    private void loadChat(final int i) {
        String str;
        long j;
        StringBuilder sb;
        JSONObject jSONObject = this.me;
        if (jSONObject == null) {
            return;
        }
        String optString = jSONObject.optString("id");
        if (i == 1) {
            j = this.chatLast;
            sb = new StringBuilder("&after=");
        } else {
            if (i != 2) {
                str = "";
                call(false, "clan/chat?me=" + optString + str, null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda389
                    @Override // ru.stalker.ts.SocialPage.Reply
                    public final void done(ShopApi.Reply reply) {
                        SocialPage.this.m11035lambda$loadChat$407$rustalkertsSocialPage(i, reply);
                    }
                });
            }
            j = this.chatFirst;
            sb = new StringBuilder("&before=");
        }
        sb.append(j);
        str = sb.toString();
        call(false, "clan/chat?me=" + optString + str, null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda389
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m11035lambda$loadChat$407$rustalkertsSocialPage(i, reply);
            }
        });
    }

    /* renamed from: lambda$loadChat$407$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11035lambda$loadChat$407$rustalkertsSocialPage(int i, ShopApi.Reply reply) {
        if (i != 2) {
            this.ui.removeCallbacks(this.chatPoll);
            if (this.visible) {
                this.ui.postDelayed(this.chatPoll, reply == null ? 8000L : 3000L);
            }
        }
        if (reply == null || !reply.ok()) {
            if (reply != null && reply.code == 403) {
                this.ui.removeCallbacks(this.chatPoll);
                toast("Чат только для бойцов клана", false);
                back();
                return;
            } else if (i == 0) {
                chatState("Нет связи", reply == null ? "Сервер не отвечает — попробуем ещё раз через несколько секунд" : SocialApi.error(reply));
                return;
            } else {
                if (i == 2) {
                    toast(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), false);
                    renderChat(3);
                    return;
                }
                return;
            }
        }
        this.chatRole = reply.body.optString("role");
        if (reply.body.has("pinned")) {
            this.chatPinned = reply.body.optJSONArray("pinned");
        }
        int optInt = reply.body.optInt("online");
        this.chatOnline.setText(optInt > 0 ? "● в сети " + optInt : "");
        JSONArray optJSONArray = reply.body.optJSONArray("messages");
        int length = optJSONArray == null ? 0 : optJSONArray.length();
        if (i == 2) {
            ArrayList arrayList = new ArrayList();
            for (int i2 = 0; i2 < length; i2++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i2);
                if (parseId(optJSONObject.optString("id")) < this.chatFirst) {
                    arrayList.add(optJSONObject);
                }
            }
            this.chatMsgs.addAll(0, arrayList);
            if (!arrayList.isEmpty()) {
                this.chatFirst = parseId(((JSONObject) arrayList.get(0)).optString("id"));
            }
            this.chatMore = length >= CHAT_PAGE;
            renderChat(2);
            return;
        }
        int i3 = 0;
        boolean z = false;
        while (i3 < length) {
            JSONObject optJSONObject2 = optJSONArray.optJSONObject(i3);
            long parseId = parseId(optJSONObject2.optString("id"));
            if (parseId > this.chatLast) {
                this.chatMsgs.add(optJSONObject2);
                this.chatLast = parseId;
                if (this.chatFirst == 0) {
                    this.chatFirst = parseId;
                }
                z = true;
            }
            i3++;
            z = z;
        }
        if (i == 0) {
            this.chatMore = length >= CHAT_PAGE;
        }
        if (i == 0 || z) {
            renderChat(i != 0 ? 1 : 0);
        }
        if (z) {
            chatRead(this.chatLast);
        }
    }

    private void sendChat(final EditText editText, final SocialViews.Plate plate) {
        String trim = editText.getText().toString().trim();
        if (trim.isEmpty() || plate.busy) {
            return;
        }
        plate.busy = true;
        plate.invalidate();
        call(true, "clan/chat", SocialApi.body("text", trim), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda431
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m11224lambda$sendChat$408$rustalkertsSocialPage(plate, editText, reply);
            }
        });
    }

    /* renamed from: lambda$sendChat$408$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11224lambda$sendChat$408$rustalkertsSocialPage(SocialViews.Plate plate, EditText editText, ShopApi.Reply reply) {
        plate.busy = false;
        plate.invalidate();
        if (reply == null) {
            toast("Нет связи с сервером", false);
        } else {
            if (!reply.ok()) {
                toast(SocialApi.error(reply), false);
                return;
            }
            editText.setText("");
            hideKeyboard();
            loadChat(1);
        }
    }

    private void chatState(String str, String str2) {
        LinearLayout linearLayout = this.chatList;
        if (linearLayout == null) {
            return;
        }
        linearLayout.removeAllViews();
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setGravity(1);
        linearLayout2.setPadding(px(20.0f), px(26.0f), px(20.0f), px(10.0f));
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageBitmap(SocialArt.bmp(this.ctx, ru.stalker.soc.R.drawable.ts__sc_ti_chat));
        linearLayout2.addView(imageView, new LinearLayout.LayoutParams(px(72.0f), px(72.0f)));
        TextView text = text(str.toUpperCase(SocialViews.RU), 16.0f, -1186094, true);
        text.setLetterSpacing(0.12f);
        text.setGravity(17);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.topMargin = px(8.0f);
        linearLayout2.addView(text, layoutParams);
        if (str2 != null) {
            TextView text2 = text(str2, 12.5f, -4673382, false);
            text2.setGravity(17);
            text2.setMaxWidth(px(440.0f));
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
            layoutParams2.topMargin = px(4.0f);
            linearLayout2.addView(text2, layoutParams2);
        }
        this.chatList.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
    }

    private void renderChat(int i) {
        String str;
        if (this.chatList == null) {
            return;
        }
        if (this.chatMsgs.isEmpty()) {
            chatState("В эфире тихо", "Напишите первым — сообщение увидят бойцы клана в «Тени», «Зове», «Чистом небе» и «Аномалии».");
            return;
        }
        int height = this.chatList.getHeight();
        int scrollY = this.chatScroll.getScrollY();
        boolean z = false;
        boolean z2 = height == 0 || this.chatScroll.getHeight() + scrollY >= height - px(80.0f);
        this.chatList.removeAllViews();
        if (this.chatMore) {
            final SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Раньше", false);
            plate.textDp = 12.0f;
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda375
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11122lambda$renderChat$409$rustalkertsSocialPage(plate, view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(170.0f), px(36.0f));
            layoutParams.gravity = 1;
            layoutParams.bottomMargin = px(2.0f);
            this.chatList.addView(plate, layoutParams);
        }
        JSONObject jSONObject = this.me;
        String optString = jSONObject == null ? "" : jSONObject.optString("id");
        boolean z3 = "leader".equals(this.chatRole) || "officer".equals(this.chatRole);
        LinearLayout linearLayout = this.chatPinBar;
        if (linearLayout != null) {
            linearLayout.removeAllViews();
        }
        if (this.chatPinned != null) {
            int i2 = 0;
            while (i2 < this.chatPinned.length()) {
                final JSONObject optJSONObject = this.chatPinned.optJSONObject(i2);
                if (optJSONObject != null) {
                    String optString2 = optJSONObject.optString("text");
                    if (optJSONObject.optString("nick").isEmpty()) {
                        str = "";
                    } else {
                        str = "  — " + optJSONObject.optString("nick");
                    }
                    TextView text = text("📌  " + optString2 + str, 12.0f, -1186094, z);
                    text.setMaxLines(2);
                    text.setEllipsize(TextUtils.TruncateAt.END);
                    text.setPadding(px(10.0f), px(6.0f), px(10.0f), px(6.0f));
                    text.setBackground(new HubViews.Panel(this.ctx, true, -534504949, -401470202));
                    if (z3) {
                        text.setOnLongClickListener(new View.OnLongClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda376
                            @Override // android.view.View.OnLongClickListener
                            public final boolean onLongClick(View view) {
                                return SocialPage.this.m11123lambda$renderChat$410$rustalkertsSocialPage(optJSONObject, view);
                            }
                        });
                    }
                    LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams2.bottomMargin = px(4.0f);
                    LinearLayout linearLayout2 = this.chatPinBar;
                    if (linearLayout2 == null) {
                        linearLayout2 = this.chatList;
                    }
                    linearLayout2.addView(text, layoutParams2);
                }
                i2++;
                z = false;
            }
        }
        Iterator<JSONObject> it = this.chatMsgs.iterator();
        JSONObject jSONObject2 = null;
        while (it.hasNext()) {
            JSONObject next = it.next();
            long optLong = next.optLong("at");
            boolean z4 = jSONObject2 == null || !sameDay(jSONObject2.optLong("at"), optLong);
            if (z4) {
                this.chatList.addView(chatDay(optLong));
            }
            this.chatList.addView(chatBubble(next, optString.equals(next.optString("profile")), z4 || !jSONObject2.optString("profile").equals(next.optString("profile")) || optLong - jSONObject2.optLong("at") > 300000, z3));
            jSONObject2 = next;
        }
        this.chatList.addOnLayoutChangeListener(new AnonymousClass25(i, height, scrollY, z2));
    }

    /* renamed from: lambda$renderChat$409$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11122lambda$renderChat$409$rustalkertsSocialPage(SocialViews.Plate plate, View view) {
        if (plate.busy) {
            return;
        }
        plate.busy = true;
        plate.invalidate();
        loadChat(2);
    }

    /* renamed from: lambda$renderChat$410$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ boolean m11123lambda$renderChat$410$rustalkertsSocialPage(JSONObject jSONObject, View view) {
        chatMod(jSONObject, "unpin");
        return true;
    }

    /* renamed from: ru.stalker.ts.SocialPage$25, reason: invalid class name */
    class AnonymousClass25 implements View.OnLayoutChangeListener {
        final /* synthetic */ boolean val$atBottom;
        final /* synthetic */ int val$mode;
        final /* synthetic */ int val$oldH;
        final /* synthetic */ int val$oldY;

        AnonymousClass25(int i, int i2, int i3, boolean z) {
            this.val$mode = i;
            this.val$oldH = i2;
            this.val$oldY = i3;
            this.val$atBottom = z;
        }

        @Override // android.view.View.OnLayoutChangeListener
        public void onLayoutChange(View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
            view.removeOnLayoutChangeListener(this);
            final int i9 = i4 - i2;
            int height = SocialPage.this.chatScroll.getHeight();
            int i10 = this.val$mode;
            if (i10 == 2) {
                SocialPage.this.chatScroll.scrollTo(0, Math.max(0, (i9 - this.val$oldH) + this.val$oldY));
                return;
            }
            if (i10 == 3) {
                SocialPage.this.chatScroll.scrollTo(0, Math.min(this.val$oldY, Math.max(0, i9 - height)));
            } else if (i10 == 0) {
                SocialPage.this.chatScroll.scrollTo(0, i9);
            } else if (this.val$atBottom) {
                SocialPage.this.chatScroll.post(new Runnable() { // from class: ru.stalker.ts.SocialPage$25$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.AnonymousClass25.this.m11264lambda$onLayoutChange$0$rustalkertsSocialPage$25(i9);
                    }
                });
            }
        }

        /* renamed from: lambda$onLayoutChange$0$ru-stalker-ts-SocialPage$25, reason: not valid java name */
        /* synthetic */ void m11264lambda$onLayoutChange$0$rustalkertsSocialPage$25(int i) {
            SocialPage.this.chatScroll.smoothScrollTo(0, i);
        }
    }

    private static boolean sameDay(long j, long j2) {
        Calendar calendar = Calendar.getInstance();
        Calendar calendar2 = Calendar.getInstance();
        calendar.setTimeInMillis(j);
        calendar2.setTimeInMillis(j2);
        return calendar.get(1) == calendar2.get(1) && calendar.get(TAB_CONTRACTS) == calendar2.get(TAB_CONTRACTS);
    }

    private View chatDay(long j) {
        String format;
        long currentTimeMillis = System.currentTimeMillis();
        if (sameDay(j, currentTimeMillis)) {
            format = "сегодня";
        } else {
            format = sameDay(j, currentTimeMillis - 86400000) ? "вчера" : new SimpleDateFormat("d MMMM", SocialViews.RU).format(new Date(j));
        }
        TextView text = text(format.toUpperCase(SocialViews.RU), 9.5f, -4673382, true);
        text.setLetterSpacing(0.16f);
        text.setPadding(px(10.0f), px(3.0f), px(10.0f), px(3.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-1728053248);
        gradientDrawable.setStroke(px(1.0f), 536870911);
        gradientDrawable.setCornerRadius(px(9.0f));
        text.setBackground(gradientDrawable);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.gravity = 1;
        layoutParams.topMargin = px(8.0f);
        layoutParams.bottomMargin = px(2.0f);
        text.setLayoutParams(layoutParams);
        return text;
    }

    private static String gameShort(String str) {
        str.hashCode();
        switch (str) {
            case "anomaly":
                return "Аномалия";
            case "cs":
                return "Небо";
            case "ns":
                return "Солянка";
            case "ts":
                return "True Stalker";
            case "cop":
                return "Зов";
            case "soc":
                return "Тень";
            default:
                return null;
        }
    }

    private View chatBubble(final JSONObject jSONObject, final boolean z, boolean z2, final boolean z3) {
        int i;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(z ? 8388613 : 8388611);
        linearLayout.setPadding(0, px(z2 ? 7.0f : 2.0f), 0, 0);
        final String optString = jSONObject.optString("profile");
        if (!z) {
            if (z2) {
                SocialViews.Avatar avatarOf = SocialViews.avatarOf(this.ctx, 0, jSONObject);
                avatarOf.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda297
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        SocialPage.this.m10939lambda$chatBubble$412$rustalkertsSocialPage(optString, view);
                    }
                });
                linearLayout.addView(avatarOf, new LinearLayout.LayoutParams(px(34.0f), px(34.0f)));
            } else {
                linearLayout.addView(new View(this.ctx), new LinearLayout.LayoutParams(px(34.0f), 1));
            }
        }
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(px(11.0f), px(6.0f), px(11.0f), px(5.0f));
        float px = px(11.0f);
        float px2 = z2 ? px(3.0f) : px;
        GradientDrawable.Orientation orientation = GradientDrawable.Orientation.TOP_BOTTOM;
        int[] iArr = new int[2];
        if (z) {
            iArr[0] = -262915824;
            iArr[1] = -264624631;
        } else {
            iArr[0] = -266790378;
            iArr[1] = -267316720;
        }
        GradientDrawable gradientDrawable = new GradientDrawable(orientation, iArr);
        float[] fArr = new float[8];
        if (z) {
            fArr[0] = px;
            fArr[1] = px;
            fArr[2] = px2;
            fArr[3] = px2;
            fArr[4] = px;
            fArr[5] = px;
            fArr[TAB_CONTRACTS] = px;
            fArr[TAB_COOP] = px;
        } else {
            fArr[0] = px2;
            fArr[1] = px2;
            fArr[2] = px;
            fArr[3] = px;
            fArr[4] = px;
            fArr[5] = px;
            fArr[TAB_CONTRACTS] = px;
            fArr[TAB_COOP] = px;
        }
        gradientDrawable.setCornerRadii(fArr);
        gradientDrawable.setStroke(px(1.0f), z ? 1894819124 : 654311423);
        linearLayout2.setBackground(gradientDrawable);
        if (z2 && !z) {
            LinearLayout linearLayout3 = new LinearLayout(this.ctx);
            linearLayout3.setOrientation(0);
            linearLayout3.setGravity(16);
            String optString2 = jSONObject.optString("role");
            boolean equals = "leader".equals(optString2);
            if (equals) {
                i = -13702;
            } else {
                int[] iArr2 = CHAT_NICKS;
                i = iArr2[Math.floorMod(optString.hashCode(), iArr2.length)];
            }
            String str = equals ? "★ " : "";
            TextView text = text(str + jSONObject.optString("nick"), 12.0f, i, true);
            text.setSingleLine(true);
            linearLayout3.addView(text);
            if (equals || "officer".equals(optString2)) {
                TextView text2 = text(equals ? "ЛИДЕР" : "ОФИЦЕР", 8.5f, -15068666, true);
                text2.setLetterSpacing(0.12f);
                text2.setPadding(px(5.0f), px(1.0f), px(5.0f), px(1.0f));
                GradientDrawable gradientDrawable2 = new GradientDrawable();
                gradientDrawable2.setColor(equals ? -1006284 : -11347768);
                gradientDrawable2.setCornerRadius(px(6.0f));
                text2.setBackground(gradientDrawable2);
                linearLayout3.addView(text2, lpLeft(TAB_CONTRACTS));
            }
            String gameShort = gameShort(jSONObject.optString("game"));
            if (gameShort != null) {
                TextView text3 = text(gameShort.toUpperCase(SocialViews.RU), 8.5f, -7567756, true);
                text3.setLetterSpacing(0.12f);
                text3.setPadding(px(5.0f), px(1.0f), px(5.0f), px(1.0f));
                GradientDrawable gradientDrawable3 = new GradientDrawable();
                gradientDrawable3.setStroke(px(1.0f), 1090519039);
                gradientDrawable3.setCornerRadius(px(6.0f));
                text3.setBackground(gradientDrawable3);
                linearLayout3.addView(text3, lpLeft(TAB_CONTRACTS));
            }
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
            layoutParams.bottomMargin = px(3.0f);
            linearLayout2.addView(linearLayout3, layoutParams);
        }
        TextView text4 = text(jSONObject.optString("text"), 13.5f, z ? -530234 : -1186094, false);
        text4.setMaxWidth(px(440.0f));
        text4.setLineSpacing(px(2.0f), 1.0f);
        linearLayout2.addView(text4, new LinearLayout.LayoutParams(-2, -2));
        View text5 = text(new SimpleDateFormat("HH:mm", SocialViews.RU).format(new Date(jSONObject.optLong("at"))), 9.5f, z ? -1712271200 : -7698826, false);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams2.gravity = 8388613;
        layoutParams2.topMargin = px(2.0f);
        linearLayout2.addView(text5, layoutParams2);
        linearLayout2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda298
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10940lambda$chatBubble$413$rustalkertsSocialPage(jSONObject, z, z3, view);
            }
        });
        linearLayout2.setOnLongClickListener(new View.OnLongClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda299
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view) {
                return SocialPage.this.m10941lambda$chatBubble$414$rustalkertsSocialPage(jSONObject, z, z3, view);
            }
        });
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams3.leftMargin = z ? px(70.0f) : px(8.0f);
        layoutParams3.rightMargin = z ? px(2.0f) : px(70.0f);
        linearLayout.addView(linearLayout2, layoutParams3);
        linearLayout.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        return linearLayout;
    }

    /* renamed from: lambda$chatBubble$412$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10939lambda$chatBubble$412$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda81
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10938lambda$chatBubble$411$rustalkertsSocialPage(str);
            }
        });
    }

    /* renamed from: lambda$chatBubble$413$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10940lambda$chatBubble$413$rustalkertsSocialPage(JSONObject jSONObject, boolean z, boolean z2, View view) {
        chatMenu(jSONObject, z, z2);
    }

    /* renamed from: lambda$chatBubble$414$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ boolean m10941lambda$chatBubble$414$rustalkertsSocialPage(JSONObject jSONObject, boolean z, boolean z2, View view) {
        chatMenu(jSONObject, z, z2);
        return true;
    }

    private void chatMenu(final JSONObject jSONObject, boolean z, boolean z2) {
        final boolean z3;
        hideKeyboard();
        LinearLayout dialogBox = dialogBox(z ? "Ваше сообщение" : jSONObject.optString("nick"), jSONObject.optString("text"));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Копировать", false);
        plate.textDp = 12.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda481
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10942lambda$chatMenu$415$rustalkertsSocialPage(jSONObject, view);
            }
        });
        linearLayout.addView(plate, new LinearLayout.LayoutParams(0, px(44.0f), 1.0f));
        if (z2) {
            if (this.chatPinned != null) {
                z3 = false;
                for (int i = 0; i < this.chatPinned.length(); i++) {
                    if (jSONObject.optString("id").equals(this.chatPinned.optJSONObject(i).optString("id"))) {
                        z3 = true;
                    }
                }
            } else {
                z3 = false;
            }
            SocialViews.Plate plate2 = new SocialViews.Plate(this.ctx, z3 ? "Открепить" : "Закрепить", false);
            plate2.textDp = 12.0f;
            plate2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda482
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10943lambda$chatMenu$416$rustalkertsSocialPage(jSONObject, z3, view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, px(44.0f), 1.0f);
            layoutParams.leftMargin = px(8.0f);
            linearLayout.addView(plate2, layoutParams);
        }
        if (z || z2) {
            SocialViews.Plate plate3 = new SocialViews.Plate(this.ctx, "Убрать", true);
            plate3.textDp = 12.0f;
            plate3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda483
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10944lambda$chatMenu$417$rustalkertsSocialPage(jSONObject, view);
                }
            });
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, px(44.0f), 1.0f);
            layoutParams2.leftMargin = px(8.0f);
            linearLayout.addView(plate3, layoutParams2);
        }
        if (!z) {
            SocialViews.Plate plate4 = new SocialViews.Plate(this.ctx, "Пожаловаться", false);
            plate4.textDp = 12.0f;
            plate4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda484
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10945lambda$chatMenu$418$rustalkertsSocialPage(jSONObject, view);
                }
            });
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, px(44.0f), 1.0f);
            layoutParams3.leftMargin = px(8.0f);
            linearLayout.addView(plate4, layoutParams3);
        }
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams4.topMargin = px(14.0f);
        dialogBox.addView(linearLayout, layoutParams4);
        showLayer(dialogBox);
    }

    /* renamed from: lambda$chatMenu$415$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10942lambda$chatMenu$415$rustalkertsSocialPage(JSONObject jSONObject, View view) {
        ClipboardManager clipboardManager = (ClipboardManager) this.ctx.getSystemService("clipboard");
        if (clipboardManager != null) {
            clipboardManager.setPrimaryClip(ClipData.newPlainText("чат", jSONObject.optString("text")));
        }
        closeLayer();
        toast("Скопировано", true);
    }

    /* renamed from: lambda$chatMenu$416$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10943lambda$chatMenu$416$rustalkertsSocialPage(JSONObject jSONObject, boolean z, View view) {
        closeLayerQuiet();
        chatMod(jSONObject, z ? "unpin" : "pin");
    }

    /* renamed from: lambda$chatMenu$417$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10944lambda$chatMenu$417$rustalkertsSocialPage(JSONObject jSONObject, View view) {
        closeLayerQuiet();
        chatMod(jSONObject, "delete");
    }

    /* renamed from: lambda$chatMenu$418$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10945lambda$chatMenu$418$rustalkertsSocialPage(JSONObject jSONObject, View view) {
        closeLayerQuiet();
        chatMod(jSONObject, "report");
    }

    private void chatMod(final JSONObject jSONObject, final String str) {
        call(true, "clan/chat", SocialApi.body("action", str, "msg", jSONObject.optString("id")), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda419
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10946lambda$chatMod$419$rustalkertsSocialPage(str, jSONObject, reply);
            }
        });
    }

    /* renamed from: lambda$chatMod$419$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10946lambda$chatMod$419$rustalkertsSocialPage(String str, JSONObject jSONObject, ShopApi.Reply reply) {
        if (reply == null) {
            toast("Нет связи с сервером", false);
            return;
        }
        if (!reply.ok()) {
            toast(SocialApi.error(reply), false);
            return;
        }
        if ("delete".equals(str)) {
            this.chatMsgs.remove(jSONObject);
            renderChat(3);
            toast("Сообщение убрано", true);
        } else {
            if (!"pin".equals(str) && !"unpin".equals(str)) {
                toast("Жалоба отправлена. После трёх жалоб сообщение скроется", true);
                return;
            }
            if (reply.body.has("pinned")) {
                this.chatPinned = reply.body.optJSONArray("pinned");
            }
            renderChat(3);
            toast("pin".equals(str) ? "Закреплено для всего клана" : "Откреплено", true);
        }
    }

    private static String warLeft(long j) {
        long max = Math.max(0L, (j - System.currentTimeMillis()) / 1000);
        if (max >= 172800) {
            return (max / 86400) + " дн.";
        }
        if (max >= 3600) {
            return (max / 3600) + " ч";
        }
        return Math.max(1L, max / 60) + " мин";
    }

    /* JADX WARN: Removed duplicated region for block: B:129:0x0491  */
    /* JADX WARN: Removed duplicated region for block: B:131:0x0495  */
    /* JADX WARN: Removed duplicated region for block: B:69:0x0386  */
    /* JADX WARN: Removed duplicated region for block: B:80:0x04a4  */
    /* JADX WARN: Removed duplicated region for block: B:95:0x03e2  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private android.view.View warCard(org.json.JSONObject r30, java.lang.String r31) {
        /*
            Method dump skipped, instructions count: 1244
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.ts.SocialPage.warCard(org.json.JSONObject, java.lang.String):android.view.View");
    }

    /* renamed from: lambda$warCard$421$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11249lambda$warCard$421$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda471
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11248lambda$warCard$420$rustalkertsSocialPage(str);
            }
        });
    }

    private View warExplainer() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(new HubViews.Panel(this.ctx, false, -535094762, -401468912));
        linearLayout.setPadding(px(10.0f), px(6.0f), px(10.0f), px(6.0f));
        String[][] strArr = {new String[]{"st_war", "Вызов", "лидер или офицер вызывает другой клан"}, new String[]{"st_time", "Неделя боёв", "весь опыт бойцов идёт в счёт войны"}, new String[]{"st_xp", "Победа", "+5000 опыта в казну клана"}};
        int i = 0;
        while (i < 3) {
            String[] strArr2 = strArr[i];
            LinearLayout linearLayout2 = new LinearLayout(this.ctx);
            linearLayout2.setOrientation(0);
            linearLayout2.setGravity(16);
            ImageView imageView = new ImageView(this.ctx);
            imageView.setImageBitmap(SocialArt.res(this.ctx, "sc_" + strArr2[0]));
            imageView.setColorFilter(-1006284);
            linearLayout2.addView(imageView, new LinearLayout.LayoutParams(px(18.0f), px(18.0f)));
            int i2 = i + 1;
            TextView text = text(i2 + ". " + strArr2[1], 12.0f, -1186094, true);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
            layoutParams.leftMargin = px(7.0f);
            linearLayout2.addView(text, layoutParams);
            TextView text2 = text("— " + strArr2[2], 11.0f, -3159884, false);
            text2.setSingleLine(true);
            text2.setEllipsize(TextUtils.TruncateAt.END);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams2.leftMargin = px(5.0f);
            linearLayout2.addView(text2, layoutParams2);
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
            if (i > 0) {
                layoutParams3.topMargin = px(3.0f);
            }
            linearLayout.addView(linearLayout2, layoutParams3);
            i = i2;
        }
        return linearLayout;
    }

    private void buildWarsBoard(LinearLayout linearLayout) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = px(4.0f);
        linearLayout.addView(warExplainer(), layoutParams);
        if (this.warsData == null) {
            linearLayout.addView(empty("Слушаю фронт…"));
            return;
        }
        JSONObject jSONObject = this.me;
        String optString = (jSONObject == null || jSONObject.optJSONObject("clan") == null) ? null : this.me.optJSONObject("clan").optString("id");
        JSONArray optJSONArray = this.warsData.optJSONArray("list");
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.topMargin = px(8.0f);
        linearLayout.addView(header("Идут войны", optJSONArray == null ? "0" : String.valueOf(optJSONArray.length())), layoutParams2);
        if (optJSONArray == null || optJSONArray.length() == 0) {
            linearLayout.addView(empty("Сейчас в Зоне мирно. Откройте любой клан — лидер или офицер может вызвать его на войну"));
        } else {
            for (int i = 0; i < optJSONArray.length(); i++) {
                LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams3.topMargin = px(6.0f);
                linearLayout.addView(warCard(optJSONArray.optJSONObject(i), optString), layoutParams3);
            }
        }
        JSONObject jSONObject2 = this.terrData;
        JSONArray optJSONArray2 = jSONObject2 == null ? null : jSONObject2.optJSONArray("list");
        HashMap hashMap = new HashMap();
        final HashMap hashMap2 = new HashMap();
        HashMap hashMap3 = new HashMap();
        if (optJSONArray2 != null) {
            for (int i2 = 0; i2 < optJSONArray2.length(); i2++) {
                JSONObject optJSONObject = optJSONArray2.optJSONObject(i2);
                JSONObject optJSONObject2 = optJSONObject.optJSONObject("owner");
                if (optJSONObject2 != null) {
                    String optString2 = optJSONObject2.optString("id");
                    hashMap.put(optString2, optJSONObject2);
                    if (!hashMap2.containsKey(optString2)) {
                        hashMap2.put(optString2, new ArrayList());
                        hashMap3.put(optString2, new String[]{"", "", "", "", "", ""});
                    }
                    ((List) hashMap2.get(optString2)).add(optJSONObject.optString("level"));
                    String[] strArr = (String[]) hashMap3.get(optString2);
                    String optString3 = optJSONObject.optString("game");
                    char c = "cop".equals(optString3) ? (char) 0 : "cs".equals(optString3) ? (char) 2 : "anomaly".equals(optString3) ? (char) 3 : "ns".equals(optString3) ? (char) 4 : "ts".equals(optString3) ? (char) 5 : (char) 1;
                    String str = strArr[c];
                    strArr[c] = str + (str.isEmpty() ? "" : ", ") + SocialViews.SectionMap.nameOf(SocialViews.SectionMap.key(optString3, optJSONObject.optString("level")));
                }
            }
        }
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
        float f = 10.0f;
        layoutParams4.topMargin = px(10.0f);
        JSONObject jSONObject3 = this.terrData;
        linearLayout.addView(header("Территории кланов", jSONObject3 == null ? null : "итоги через " + until(jSONObject3.optLong("weekLeft"))), layoutParams4);
        if (hashMap2.isEmpty()) {
            linearLayout.addView(empty("Флагов на карте пока нет. Территорию получает клан, набравший за неделю больше всех влияния на локации"));
            return;
        }
        ArrayList arrayList = new ArrayList(hashMap2.keySet());
        arrayList.sort(new Comparator() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda245
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return SocialPage.lambda$buildWarsBoard$422(hashMap2, (String) obj, (String) obj2);
            }
        });
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            final String str2 = (String) it.next();
            JSONObject jSONObject4 = (JSONObject) hashMap.get(str2);
            LinearLayout linearLayout2 = new LinearLayout(this.ctx);
            linearLayout2.setOrientation(0);
            linearLayout2.setGravity(16);
            linearLayout2.setBackground(new HubViews.Panel(this.ctx, false, -535094762, -401468912));
            linearLayout2.setPadding(px(f), px(5.0f), px(12.0f), px(5.0f));
            linearLayout2.addView(new SocialViews.Hex(this.ctx, jSONObject4.optInt("emblem"), jSONObject4.optInt("color")), new LinearLayout.LayoutParams(px(32.0f), px(38.0f)));
            LinearLayout linearLayout3 = new LinearLayout(this.ctx);
            linearLayout3.setOrientation(1);
            linearLayout3.addView(text("[" + jSONObject4.optString("tag") + "] " + jSONObject4.optString("name"), 13.0f, SocialArt.clanColor(jSONObject4.optInt("color")), true));
            String[] strArr2 = (String[]) hashMap3.get(str2);
            StringBuilder sb = new StringBuilder();
            String[] strArr3 = {"ЗП", "ТЧ", "ЧН", "АН", "НС", "TS"};
            Iterator it2 = it;
            for (int i3 = 0; i3 < TAB_CONTRACTS; i3++) {
                if (!strArr2[i3].isEmpty()) {
                    sb.append(sb.length() == 0 ? "" : "  ·  ");
                    sb.append(strArr3[i3]);
                    sb.append(": ");
                    sb.append(strArr2[i3]);
                }
            }
            TextView text = text(sb.toString(), 11.0f, -3159884, false);
            text.setSingleLine(true);
            text.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout3.addView(text);
            LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams5.leftMargin = px(9.0f);
            linearLayout2.addView(linearLayout3, layoutParams5);
            ImageView imageView = new ImageView(this.ctx);
            imageView.setImageBitmap(SocialArt.res(this.ctx, "sc_flag"));
            imageView.setColorFilter(SocialArt.clanColor(jSONObject4.optInt("color")), PorterDuff.Mode.MULTIPLY);
            linearLayout2.addView(imageView, new LinearLayout.LayoutParams(px(20.0f), px(20.0f)));
            TextView text2 = text(String.valueOf(((List) hashMap2.get(str2)).size()), 16.0f, -13702, true);
            text2.setPadding(px(3.0f), 0, 0, 0);
            linearLayout2.addView(text2);
            linearLayout2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda246
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10928lambda$buildWarsBoard$424$rustalkertsSocialPage(str2, view);
                }
            });
            pressable(linearLayout2);
            linearLayout.addView(linearLayout2, rowLp());
            it = it2;
            f = 10.0f;
        }
    }

    static /* synthetic */ int lambda$buildWarsBoard$422(Map map, String str, String str2) {
        return ((List) map.get(str2)).size() - ((List) map.get(str)).size();
    }

    /* renamed from: lambda$buildWarsBoard$424$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10928lambda$buildWarsBoard$424$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda398
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10927lambda$buildWarsBoard$423$rustalkertsSocialPage(str);
            }
        });
    }

    private void addClanWarSection(LinearLayout linearLayout, final JSONObject jSONObject, final String str, String str2) {
        String str3;
        String str4;
        String str5;
        boolean z;
        ArrayList arrayList;
        JSONObject optJSONObject;
        JSONArray optJSONArray = jSONObject.optJSONArray("wars");
        boolean z2 = "leader".equals(str2) || "officer".equals(str2);
        JSONObject jSONObject2 = this.me;
        JSONObject optJSONObject2 = jSONObject2 == null ? null : jSONObject2.optJSONObject("clan");
        String optString = optJSONObject2 == null ? null : optJSONObject2.optString("id");
        boolean z3 = optJSONObject2 != null && ("leader".equals(optJSONObject2.optString("role")) || "officer".equals(optJSONObject2.optString("role")));
        ArrayList arrayList2 = new ArrayList();
        ArrayList arrayList3 = new ArrayList();
        if (optJSONArray != null) {
            int i = 0;
            while (i < optJSONArray.length()) {
                JSONObject optJSONObject3 = optJSONArray.optJSONObject(i);
                String optString2 = optJSONObject3.optString("status");
                JSONArray jSONArray = optJSONArray;
                if ("active".equals(optString2) || "pending".equals(optString2)) {
                    arrayList2.add(optJSONObject3);
                } else if ("done".equals(optString2)) {
                    arrayList3.add(optJSONObject3);
                }
                i++;
                optJSONArray = jSONArray;
            }
        }
        int optInt = jSONObject.optInt("warsWon");
        linearLayout.addView(header("Войны", optInt > 0 ? "побед: " + optInt : arrayList2.isEmpty() ? "мирно" : null));
        int i2 = -1;
        if (arrayList2.isEmpty()) {
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.topMargin = px(6.0f);
            linearLayout.addView(warExplainer(), layoutParams);
        }
        Iterator it = arrayList2.iterator();
        while (it.hasNext()) {
            JSONObject jSONObject3 = (JSONObject) it.next();
            Iterator it2 = it;
            boolean z4 = z3;
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(i2, -2);
            layoutParams2.topMargin = px(6.0f);
            linearLayout.addView(warCard(jSONObject3, optString), layoutParams2);
            if ("pending".equals(jSONObject3.optString("status")) && (optJSONObject = jSONObject3.optJSONObject("b")) != null && str.equals(optJSONObject.optString("id")) && z2) {
                LinearLayout linearLayout2 = new LinearLayout(this.ctx);
                linearLayout2.setOrientation(0);
                z = z2;
                SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Принять бой", true);
                plate.textDp = 13.0f;
                final String optString3 = jSONObject3.optString("id");
                plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda264
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        SocialPage.this.m10823lambda$addClanWarSection$426$rustalkertsSocialPage(optString3, view);
                    }
                });
                arrayList = arrayList2;
                linearLayout2.addView(plate, new LinearLayout.LayoutParams(0, px(42.0f), 1.0f));
                SocialViews.Plate plate2 = new SocialViews.Plate(this.ctx, "Отклонить", false);
                plate2.textDp = 13.0f;
                plate2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda265
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        SocialPage.this.m10824lambda$addClanWarSection$427$rustalkertsSocialPage(optString3, view);
                    }
                });
                LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, px(42.0f), 1.0f);
                layoutParams3.leftMargin = px(8.0f);
                linearLayout2.addView(plate2, layoutParams3);
                LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams4.topMargin = px(6.0f);
                linearLayout.addView(linearLayout2, layoutParams4);
            } else {
                z = z2;
                arrayList = arrayList2;
            }
            it = it2;
            z3 = z4;
            z2 = z;
            arrayList2 = arrayList;
            i2 = -1;
        }
        boolean z5 = z3;
        ArrayList<JSONObject> arrayList4 = arrayList2;
        if (arrayList4.isEmpty() && arrayList3.isEmpty()) {
            if (str2 != null) {
                str5 = "Клан ещё не воевал. Лидер и офицеры могут вызвать другой клан на неделю войны — побеждает тот, чьи бойцы наберут больше опыта";
            } else {
                str5 = "Клан ещё не воевал";
            }
            linearLayout.addView(empty(str5));
        }
        String str6 = "a";
        if (str2 == null && z5 && optString != null && !optString.equals(str)) {
            boolean z6 = false;
            for (JSONObject jSONObject4 : arrayList4) {
                JSONObject optJSONObject4 = jSONObject4.optJSONObject("a");
                JSONObject optJSONObject5 = jSONObject4.optJSONObject("b");
                if (optJSONObject4 != null && optJSONObject5 != null && (optString.equals(optJSONObject4.optString("id")) || optString.equals(optJSONObject5.optString("id")))) {
                    z6 = true;
                }
            }
            if (!z6) {
                SocialViews.Plate plate3 = new SocialViews.Plate(this.ctx, "Вызвать на войну", true);
                plate3.textDp = 14.0f;
                plate3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda266
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        SocialPage.this.m10826lambda$addClanWarSection$429$rustalkertsSocialPage(jSONObject, str, view);
                    }
                });
                LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, px(46.0f));
                layoutParams5.topMargin = px(6.0f);
                linearLayout.addView(plate3, layoutParams5);
            }
            SocialViews.Plate plate4 = new SocialViews.Plate(this.ctx, "Вызвать на битву", true);
            plate4.textDp = 14.0f;
            plate4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda267
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10827lambda$addClanWarSection$430$rustalkertsSocialPage(str, jSONObject, view);
                }
            });
            LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, px(46.0f));
            layoutParams6.topMargin = px(6.0f);
            linearLayout.addView(plate4, layoutParams6);
        }
        int i3 = 0;
        while (i3 < Math.min(3, arrayList3.size())) {
            JSONObject jSONObject5 = (JSONObject) arrayList3.get(i3);
            JSONObject optJSONObject6 = jSONObject5.optJSONObject(str6);
            JSONObject optJSONObject7 = jSONObject5.optJSONObject("b");
            if (optJSONObject6 == null || optJSONObject7 == null) {
                str3 = str6;
            } else {
                boolean equals = str.equals(optJSONObject6.optString("id"));
                if (equals) {
                    optJSONObject6 = optJSONObject7;
                }
                long optLong = equals ? jSONObject5.optLong("scoreA") : jSONObject5.optLong("scoreB");
                long optLong2 = equals ? jSONObject5.optLong("scoreB") : jSONObject5.optLong("scoreA");
                String optString4 = jSONObject5.isNull("winner") ? null : jSONObject5.optString("winner", null);
                if (optString4 == null) {
                    str4 = "Ничья";
                } else {
                    str4 = optString4.equals(str) ? "Победа" : "Поражение";
                }
                str3 = str6;
                TextView text = text(str4 + " · [" + optJSONObject6.optString("tag") + "] " + optJSONObject6.optString("name") + " · " + ShopPage.fmt(optLong) + " : " + ShopPage.fmt(optLong2), 12.0f, (optString4 == null || !optString4.equals(str)) ? -7567756 : -9708437, false);
                text.setPadding(0, px(4.0f), 0, 0);
                linearLayout.addView(text);
            }
            i3++;
            str6 = str3;
        }
    }

    /* renamed from: lambda$addClanWarSection$426$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10823lambda$addClanWarSection$426$rustalkertsSocialPage(final String str, View view) {
        confirm("Принять вызов? Неделю будет считаться опыт бойцов обоих кланов, победителю +5000 в казну.", "Принять", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10822lambda$addClanWarSection$425$rustalkertsSocialPage(str);
            }
        });
    }

    /* renamed from: lambda$addClanWarSection$425$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10822lambda$addClanWarSection$425$rustalkertsSocialPage(String str) {
        clanAction(SocialApi.body("action", "war_accept", "war", str), "Война началась!");
    }

    /* renamed from: lambda$addClanWarSection$427$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10824lambda$addClanWarSection$427$rustalkertsSocialPage(String str, View view) {
        clanAction(SocialApi.body("action", "war_decline", "war", str), "Вызов отклонён");
    }

    /* renamed from: lambda$addClanWarSection$429$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10826lambda$addClanWarSection$429$rustalkertsSocialPage(JSONObject jSONObject, final String str, View view) {
        confirm("Вызвать «" + jSONObject.optJSONObject("clan").optString("name") + "» на войну? Если примут — неделю считается опыт бойцов, победителю +5000 в казну клана.", "Вызвать", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda275
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10825lambda$addClanWarSection$428$rustalkertsSocialPage(str);
            }
        });
    }

    /* renamed from: lambda$addClanWarSection$428$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10825lambda$addClanWarSection$428$rustalkertsSocialPage(String str) {
        clanAction(SocialApi.body("action", "war_challenge", "c", str), "Вызов отправлен");
    }

    /* renamed from: lambda$addClanWarSection$430$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10827lambda$addClanWarSection$430$rustalkertsSocialPage(String str, JSONObject jSONObject, View view) {
        battleChallenge(str, jSONObject.optJSONObject("clan") == null ? "" : jSONObject.optJSONObject("clan").optString("name"));
    }

    private void addClanGoal(LinearLayout linearLayout, JSONObject jSONObject) {
        final JSONObject optJSONObject = jSONObject.optJSONObject("goal");
        if (optJSONObject == null) {
            return;
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(10.0f);
        linearLayout.addView(header("Цель недели", "до конца недели " + until(jSONObject.optLong("weekLeft"))), layoutParams);
        try {
            JSONObject jSONObject2 = new JSONObject();
            jSONObject2.put("title", "Бойцы клана: " + ShopPage.fmt(optJSONObject.optLong("goal")) + " " + optJSONObject.optString("title"));
            jSONObject2.put("icon", optJSONObject.optString("icon"));
            jSONObject2.put("goal", optJSONObject.optLong("goal"));
            jSONObject2.put("value", optJSONObject.optLong("value"));
            jSONObject2.put("xp", optJSONObject.optLong("reward"));
            jSONObject2.put("done", optJSONObject.optBoolean("done"));
            jSONObject2.put("claimed", optJSONObject.optBoolean("done"));
            SocialViews.ContractCard contractCard = new SocialViews.ContractCard(this.ctx, jSONObject2);
            contractCard.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda388
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10815lambda$addClanGoal$431$rustalkertsSocialPage(optJSONObject, view);
                }
            });
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, px(84.0f));
            layoutParams2.topMargin = px(6.0f);
            linearLayout.addView(contractCard, layoutParams2);
        } catch (Exception unused) {
        }
    }

    /* renamed from: lambda$addClanGoal$431$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10815lambda$addClanGoal$431$rustalkertsSocialPage(JSONObject jSONObject, View view) {
        String str;
        if (jSONObject.optBoolean("done")) {
            str = "Цель недели выполнена — в казну клана +" + jSONObject.optLong("reward") + " опыта";
        } else {
            str = "Цель засчитывается сама по игре всех бойцов. Награда — +" + jSONObject.optLong("reward") + " опыта в казну клана";
        }
        toast(str, jSONObject.optBoolean("done"));
    }

    private void addClanTerritories(LinearLayout linearLayout, JSONObject jSONObject) {
        String str;
        JSONArray optJSONArray = jSONObject.optJSONArray("held");
        JSONArray optJSONArray2 = jSONObject.optJSONArray("fighting");
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(10.0f);
        linearLayout.addView(header("Территории", (optJSONArray == null || optJSONArray.length() <= 0) ? null : "держим: " + optJSONArray.length()), layoutParams);
        if (optJSONArray != null && optJSONArray.length() > 0) {
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            for (int i = 0; i < optJSONArray.length(); i++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                String gameShort = gameShort(optJSONObject.optString("game"));
                StringBuilder sb = (StringBuilder) linkedHashMap.get(gameShort == null ? "" : gameShort);
                if (sb == null) {
                    if (gameShort == null) {
                        gameShort = "";
                    }
                    sb = new StringBuilder();
                    linkedHashMap.put(gameShort, sb);
                }
                if (sb.length() > 0) {
                    sb.append(", ");
                }
                sb.append(optJSONObject.optString("name"));
            }
            StringBuilder sb2 = new StringBuilder();
            for (Map.Entry entry : linkedHashMap.entrySet()) {
                if (sb2.length() > 0) {
                    sb2.append("; ");
                }
                if (!((String) entry.getKey()).isEmpty()) {
                    sb2.append((String) entry.getKey());
                    sb2.append(" — ");
                }
                sb2.append((CharSequence) entry.getValue());
            }
            TextView text = text("Флаг клана стоит: " + String.valueOf(sb2) + ". Бойцам там +5 % опыта, казне +1000 за неделю", 12.0f, -9708437, false);
            text.setPadding(0, px(4.0f), 0, px(2.0f));
            linearLayout.addView(text);
        }
        if (optJSONArray2 != null && optJSONArray2.length() > 0) {
            for (int i2 = 0; i2 < optJSONArray2.length(); i2++) {
                JSONObject optJSONObject2 = optJSONArray2.optJSONObject(i2);
                JSONObject optJSONObject3 = optJSONObject2.optJSONObject("leader");
                long optLong = optJSONObject2.optLong("mine");
                long optLong2 = optJSONObject2.optLong("leaderPoints");
                boolean z = optJSONObject3 != null && jSONObject.optJSONObject("clan").optString("id").equals(optJSONObject3.optString("id"));
                String optString = optJSONObject2.optString("name");
                String fmt = ShopPage.fmt(optLong);
                if (z) {
                    str = " — лидируем";
                } else if (optJSONObject3 != null) {
                    str = " — впереди [" + optJSONObject3.optString("tag") + "] " + ShopPage.fmt(optLong2);
                } else {
                    str = "";
                }
                TextView text2 = text(optString + ": влияние " + fmt + str, 12.0f, z ? -13702 : -3159884, false);
                text2.setPadding(0, px(3.0f), 0, 0);
                linearLayout.addView(text2);
            }
            return;
        }
        if (optJSONArray == null || optJSONArray.length() == 0) {
            linearLayout.addView(empty("Играйте на локациях — дела бойцов копят влияние клана там. Лидер недели получает территорию: флаг на карте Зоны, +5 % опыта бойцам и +1000 в казну"));
        }
    }

    private void addClanBoard(LinearLayout linearLayout, JSONObject jSONObject, final boolean z) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(10.0f);
        linearLayout.addView(header("Доска клана", "только для своих"), layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        final EditText field = field("Объявление для бойцов (до 200 знаков)", "", 200, false);
        linearLayout2.addView(field, new LinearLayout.LayoutParams(0, px(44.0f), 1.0f));
        SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Повесить", true);
        plate.textDp = 13.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda405
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10811lambda$addClanBoard$432$rustalkertsSocialPage(field, view);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(px(120.0f), px(42.0f));
        layoutParams2.leftMargin = px(8.0f);
        linearLayout2.addView(plate, layoutParams2);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
        float f = 6.0f;
        layoutParams3.topMargin = px(6.0f);
        linearLayout.addView(linearLayout2, layoutParams3);
        JSONArray optJSONArray = jSONObject.optJSONArray("posts");
        if (optJSONArray == null || optJSONArray.length() == 0) {
            linearLayout.addView(empty("Пока пусто. Договоритесь о сборе, войне или дележе хабара"));
            return;
        }
        JSONObject jSONObject2 = this.me;
        String optString = jSONObject2 != null ? jSONObject2.optString("id") : "";
        int i = 0;
        while (i < optJSONArray.length()) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i);
            LinearLayout linearLayout3 = new LinearLayout(this.ctx);
            linearLayout3.setOrientation(0);
            linearLayout3.setBackground(new HubViews.Panel(this.ctx, false, -535094762, -401468912));
            linearLayout3.setPadding(px(10.0f), px(f), px(10.0f), px(f));
            linearLayout3.addView(SocialViews.avatarOf(this.ctx, 0, optJSONObject), new LinearLayout.LayoutParams(px(32.0f), px(32.0f)));
            LinearLayout linearLayout4 = new LinearLayout(this.ctx);
            linearLayout4.setOrientation(1);
            linearLayout4.addView(text(optJSONObject.optString("nick") + " · " + ago(System.currentTimeMillis() - optJSONObject.optLong("at")) + " назад", 10.5f, -1006284, true));
            linearLayout4.addView(text(optJSONObject.optString("text"), 12.5f, -1186094, false));
            LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams4.leftMargin = px(9.0f);
            linearLayout3.addView(linearLayout4, layoutParams4);
            final String optString2 = optJSONObject.optString("id");
            final boolean equals = optString.equals(optJSONObject.optString("profile"));
            linearLayout3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda406
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10814lambda$addClanBoard$435$rustalkertsSocialPage(equals, z, optString2, view);
                }
            });
            LinearLayout.LayoutParams rowLp = rowLp();
            rowLp.topMargin = px(5.0f);
            linearLayout.addView(linearLayout3, rowLp);
            i++;
            f = 6.0f;
        }
    }

    /* renamed from: lambda$addClanBoard$432$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10811lambda$addClanBoard$432$rustalkertsSocialPage(EditText editText, View view) {
        String trim = editText.getText().toString().trim();
        if (trim.isEmpty()) {
            toast("Напишите объявление", false);
        } else {
            hideKeyboard();
            clanAction(SocialApi.body("action", "post", "text", trim), "Объявление на доске");
        }
    }

    /* renamed from: lambda$addClanBoard$433$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10812lambda$addClanBoard$433$rustalkertsSocialPage(String str) {
        clanAction(SocialApi.body("action", "post_delete", "post", str), "Снято");
    }

    /* renamed from: lambda$addClanBoard$435$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10814lambda$addClanBoard$435$rustalkertsSocialPage(boolean z, boolean z2, final String str, View view) {
        if (z || z2) {
            confirm("Снять объявление с доски?", "Снять", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda203
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m10812lambda$addClanBoard$433$rustalkertsSocialPage(str);
                }
            });
        } else {
            confirm("Пожаловаться на объявление? После трёх жалоб оно скроется.", "Пожаловаться", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda204
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m10813lambda$addClanBoard$434$rustalkertsSocialPage(str);
                }
            });
        }
    }

    /* renamed from: lambda$addClanBoard$434$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10813lambda$addClanBoard$434$rustalkertsSocialPage(String str) {
        clanAction(SocialApi.body("action", "post_report", "post", str), "Жалоба отправлена");
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Removed duplicated region for block: B:190:0x05a6  */
    /* JADX WARN: Removed duplicated region for block: B:193:0x05ca  */
    /* JADX WARN: Removed duplicated region for block: B:196:0x05be  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static java.lang.String clanLogText(org.json.JSONObject r24) {
        /*
            Method dump skipped, instructions count: 1862
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.ts.SocialPage.clanLogText(org.json.JSONObject):java.lang.String");
    }

    private static String clanLogChange(long j, String str) {
        String fmt;
        StringBuilder sb;
        if (j == 0) {
            return "";
        }
        if (j > 0) {
            fmt = ShopPage.fmt(j);
            sb = new StringBuilder(" · +");
        } else {
            fmt = ShopPage.fmt(-j);
            sb = new StringBuilder(" · −");
        }
        sb.append(fmt);
        sb.append(str);
        return sb.toString();
    }

    private void addClanLog(LinearLayout linearLayout, JSONObject jSONObject) {
        JSONArray optJSONArray = jSONObject.optJSONArray("log");
        if (optJSONArray == null || optJSONArray.length() == 0) {
            return;
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(10.0f);
        linearLayout.addView(header("Журнал клана", null), layoutParams);
        for (int i = 0; i < Math.min(15, optJSONArray.length()); i++) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i);
            if (optJSONObject != null) {
                String optString = optJSONObject.optString("kind");
                int i2 = (optString.startsWith("war_won") || "territory".equals(optString) || "goal".equals(optString)) ? -9708437 : optString.startsWith("war") ? -30112 : -3159884;
                TextView text = text("● " + clanLogText(optJSONObject) + "  ·  " + ago(System.currentTimeMillis() - optJSONObject.optLong("at")) + " назад", 11.5f, i2, false);
                text.setPadding(0, px(3.0f), 0, 0);
                JSONObject optJSONObject2 = optJSONObject.optJSONObject("data");
                final String optString2 = optJSONObject2 == null ? "" : optJSONObject2.optString("profile");
                if (optString2.matches("[0-9a-f]{40}")) {
                    text.append("  ›");
                    text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda396
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            SocialPage.this.m10819lambda$addClanLog$437$rustalkertsSocialPage(optString2, view);
                        }
                    });
                    pressable(text);
                }
                linearLayout.addView(text);
            }
        }
    }

    /* renamed from: lambda$addClanLog$437$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10819lambda$addClanLog$437$rustalkertsSocialPage(final String str, View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda270
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10818lambda$addClanLog$436$rustalkertsSocialPage(str);
            }
        });
    }

    private View memberCard(final JSONObject jSONObject, final String str) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        JSONObject optJSONObject = jSONObject.optJSONObject("clan");
        final String optString = optJSONObject == null ? "member" : optJSONObject.optString("role");
        HubViews.Panel panel = new HubViews.Panel(this.ctx, false, -535094762, -401468912);
        if ("leader".equals(optString)) {
            panel.tint(519087412);
        }
        linearLayout.setBackground(panel);
        linearLayout.setPadding(px(8.0f), px(5.0f), px(10.0f), px(5.0f));
        SocialViews.Avatar avatarOf = SocialViews.avatarOf(this.ctx, 0, jSONObject);
        avatarOf.state = SocialViews.stateOf(jSONObject);
        linearLayout.addView(avatarOf, new LinearLayout.LayoutParams(px(46.0f), px(46.0f)));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        TextView text = text(jSONObject.optString("nick"), 13.5f, -1186094, true);
        text.setSingleLine(true);
        text.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout3.addView(text);
        int i = "leader".equals(optString) ? -1006284 : "officer".equals(optString) ? -8600336 : -7567756;
        if (!"member".equals(optString)) {
            ImageView imageView = new ImageView(this.ctx);
            imageView.setImageBitmap(SocialArt.bmp(this.ctx, "leader".equals(optString) ? ru.stalker.soc.R.drawable.ts__sc_ti_leader : ru.stalker.soc.R.drawable.ts__sc_ti_officer));
            imageView.setColorFilter(i);
            linearLayout3.addView(imageView, lpLeftSized(5, 13, 13));
        }
        linearLayout2.addView(linearLayout3);
        TextView text2 = text(roleName(optString).toUpperCase(SocialViews.RU), 9.0f, i, true);
        text2.setLetterSpacing(0.14f);
        linearLayout2.addView(text2);
        int stateOf = SocialViews.stateOf(jSONObject);
        TextView text3 = text((stateOf == 2 ? "● " : "") + statusLine(jSONObject), 10.5f, stateOf == 2 ? -9708437 : stateOf == 1 ? -2050987 : -7567756, stateOf > 0);
        text3.setSingleLine(true);
        text3.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(text3);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.leftMargin = px(9.0f);
        linearLayout.addView(linearLayout2, layoutParams);
        ImageView imageView2 = new ImageView(this.ctx);
        imageView2.setImageBitmap(SocialArt.patch(this.ctx, jSONObject.optString("faction")));
        linearLayout.addView(imageView2, new LinearLayout.LayoutParams(px(26.0f), px(26.0f)));
        final String optString2 = jSONObject.optString("id");
        JSONObject jSONObject2 = this.me;
        final boolean z = (jSONObject2 == null || !optString2.equals(jSONObject2.optString("id"))) && ("leader".equals(str) || ("officer".equals(str) && "member".equals(optString)));
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda417
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11067lambda$memberCard$439$rustalkertsSocialPage(z, jSONObject, optString, str, optString2, view);
            }
        });
        pressable(linearLayout);
        return linearLayout;
    }

    /* renamed from: lambda$memberCard$439$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11067lambda$memberCard$439$rustalkertsSocialPage(boolean z, JSONObject jSONObject, String str, String str2, final String str3, View view) {
        if (z) {
            memberMenu(jSONObject, str, str2);
        } else {
            go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda423
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11066lambda$memberCard$438$rustalkertsSocialPage(str3);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void inviteToClan() {
        JSONObject jSONObject = this.me;
        if (jSONObject == null) {
            return;
        }
        call(false, "friends?id=" + jSONObject.optString("id"), null, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda7
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m11027lambda$inviteToClan$441$rustalkertsSocialPage(reply);
            }
        });
    }

    /* renamed from: lambda$inviteToClan$441$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11027lambda$inviteToClan$441$rustalkertsSocialPage(ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            toast(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), false);
            return;
        }
        JSONArray optJSONArray = reply.body.optJSONArray("friends");
        boolean z = optJSONArray == null || optJSONArray.length() == 0;
        LinearLayout dialogBox = dialogBox("Позвать в клан", z ? "Позвать можно только друга — сначала добавьте друзей" : "Друг получит приглашение в личных сообщениях");
        if (!z) {
            for (int i = 0; i < optJSONArray.length() && i < 15; i++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                if (optJSONObject != null) {
                    final String optString = optJSONObject.optString("id");
                    final String optString2 = optJSONObject.optString("nick");
                    addMenu(dialogBox, optString2, false, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda157
                        @Override // java.lang.Runnable
                        public final void run() {
                            SocialPage.this.m11026lambda$inviteToClan$440$rustalkertsSocialPage(optString, optString2);
                        }
                    });
                }
            }
        }
        showLayer(dialogBox);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: sendClanInvite, reason: merged with bridge method [inline-methods] */
    public void m11026lambda$inviteToClan$440$rustalkertsSocialPage(String str, final String str2) {
        closeLayerQuiet();
        call(true, "clan", SocialApi.body("action", "invite", "target", str), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda288
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m11225lambda$sendClanInvite$442$rustalkertsSocialPage(str2, reply);
            }
        });
    }

    /* renamed from: lambda$sendClanInvite$442$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11225lambda$sendClanInvite$442$rustalkertsSocialPage(String str, ShopApi.Reply reply) {
        if (reply == null) {
            toast("Нет связи с сервером", false);
        } else {
            if (!reply.ok()) {
                toast(SocialApi.error(reply), false);
                return;
            }
            toast("Приглашение отправлено: " + str, true);
        }
    }

    private void memberMenu(JSONObject jSONObject, String str, String str2) {
        final String optString = jSONObject.optString("id");
        final String optString2 = jSONObject.optString("nick");
        LinearLayout dialogBox = dialogBox(optString2, null);
        addMenu(dialogBox, "Досье", false, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda68
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11069lambda$memberMenu$444$rustalkertsSocialPage(optString);
            }
        });
        if ("leader".equals(str2)) {
            if ("member".equals(str)) {
                addMenu(dialogBox, "Сделать офицером", false, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda69
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m11070lambda$memberMenu$445$rustalkertsSocialPage(optString, optString2);
                    }
                });
            }
            if ("officer".equals(str)) {
                addMenu(dialogBox, "Снять с офицеров", false, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda70
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialPage.this.m11071lambda$memberMenu$446$rustalkertsSocialPage(optString);
                    }
                });
            }
            addMenu(dialogBox, "Передать лидерство", false, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda71
                @Override // java.lang.Runnable
                public final void run() {
                    SocialPage.this.m11073lambda$memberMenu$448$rustalkertsSocialPage(optString2, optString);
                }
            });
        }
        addMenu(dialogBox, "Исключить из клана", true, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda72
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11075lambda$memberMenu$450$rustalkertsSocialPage(optString2, optString);
            }
        });
        showLayer(dialogBox);
    }

    /* renamed from: lambda$memberMenu$444$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11069lambda$memberMenu$444$rustalkertsSocialPage(final String str) {
        closeLayerQuiet();
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11068lambda$memberMenu$443$rustalkertsSocialPage(str);
            }
        });
    }

    /* renamed from: lambda$memberMenu$445$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11070lambda$memberMenu$445$rustalkertsSocialPage(String str, String str2) {
        clanAction(SocialApi.body("action", "promote", "target", str), str2 + " — офицер");
    }

    /* renamed from: lambda$memberMenu$446$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11071lambda$memberMenu$446$rustalkertsSocialPage(String str) {
        clanAction(SocialApi.body("action", "demote", "target", str), "Готово");
    }

    /* renamed from: lambda$memberMenu$448$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11073lambda$memberMenu$448$rustalkertsSocialPage(final String str, final String str2) {
        confirm("Передать лидерство «" + str + "»? Вы станете офицером.", "Передать", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda495
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11072lambda$memberMenu$447$rustalkertsSocialPage(str2, str);
            }
        });
    }

    /* renamed from: lambda$memberMenu$447$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11072lambda$memberMenu$447$rustalkertsSocialPage(String str, String str2) {
        clanAction(SocialApi.body("action", "transfer", "target", str), "Лидер теперь — " + str2);
    }

    /* renamed from: lambda$memberMenu$450$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11075lambda$memberMenu$450$rustalkertsSocialPage(final String str, final String str2) {
        confirm("Исключить «" + str + "» из клана?", "Исключить", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda449
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11074lambda$memberMenu$449$rustalkertsSocialPage(str2, str);
            }
        });
    }

    /* renamed from: lambda$memberMenu$449$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11074lambda$memberMenu$449$rustalkertsSocialPage(String str, String str2) {
        clanAction(SocialApi.body("action", "kick", "target", str), str2 + " исключён");
    }

    private void addMenu(LinearLayout linearLayout, String str, boolean z, final Runnable runnable) {
        SocialViews.Plate plate = new SocialViews.Plate(this.ctx, str, false);
        plate.textDp = 13.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(42.0f));
        layoutParams.topMargin = px(6.0f);
        linearLayout.addView(plate, layoutParams);
        if (z) {
            plate.setAlpha(0.85f);
        }
    }

    private void clanAction(final JSONObject jSONObject, final String str) {
        closeLayerQuiet();
        call(true, "clan", jSONObject, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda261
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10951lambda$clanAction$452$rustalkertsSocialPage(str, jSONObject, reply);
            }
        });
    }

    /* renamed from: lambda$clanAction$452$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10951lambda$clanAction$452$rustalkertsSocialPage(String str, JSONObject jSONObject, ShopApi.Reply reply) {
        if (reply == null) {
            toast("Нет связи с сервером", false);
            return;
        }
        if (!reply.ok()) {
            toast(SocialApi.error(reply), false);
            return;
        }
        if (str != null) {
            toast(str, true);
        }
        loadMe(true);
        JSONObject optJSONObject = reply.body.optJSONObject("clan");
        if (optJSONObject != null) {
            String optString = reply.body.isNull("myRole") ? null : reply.body.optString("myRole", null);
            if (optString != null && this.me != null) {
                try {
                    JSONObject jSONObject2 = new JSONObject();
                    jSONObject2.put("id", optJSONObject.optString("id"));
                    jSONObject2.put("name", optJSONObject.optString("name"));
                    jSONObject2.put("tag", optJSONObject.optString("tag"));
                    jSONObject2.put("color", optJSONObject.optInt("color"));
                    jSONObject2.put("emblem", optJSONObject.optInt("emblem"));
                    jSONObject2.put("role", optString);
                    this.me.put("clan", jSONObject2);
                } catch (Exception unused) {
                }
            } else if (this.me != null && "join".equals(jSONObject.optString("action")) && reply.body.optBoolean("requested")) {
                toast("Заявка подана — ждите ответа лидера", true);
            }
            renderClan(reply.body);
            return;
        }
        if ("cancel".equals(jSONObject.optString("action"))) {
            m11248lambda$warCard$420$rustalkertsSocialPage(jSONObject.optString("c"));
            return;
        }
        JSONObject jSONObject3 = this.me;
        if (jSONObject3 != null) {
            jSONObject3.remove("clan");
        }
        this.stack.clear();
        this.liveReturnDepth = -1;
        this.current = new SocialPage$$ExternalSyntheticLambda35(this);
        buildClanList();
    }

    private final class ClanBanner extends View {
        final JSONObject cl;
        private final Paint p;
        private final Path path;
        private final RectF r;
        private final TextPaint tp;

        ClanBanner(JSONObject jSONObject) {
            super(SocialPage.this.ctx);
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.path = new Path();
            this.cl = jSONObject;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            int clanColor = SocialArt.clanColor(this.cl.optInt("color"));
            this.p.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, height, SocialPage.mix(clanColor, -16777216, 0.86f), -16119544, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, 0.0f, width, height, this.p);
            float f = width / 2.0f;
            this.p.setShader(new RadialGradient(f, height * 0.3f, width * 0.8f, 1426063360 | (clanColor & 16777215), 0, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, 0.0f, width, height, this.p);
            this.p.setShader(null);
            this.p.setColor(335544320);
            this.p.setStrokeWidth(SocialPage.this.px(9.0f));
            float f2 = -height;
            while (f2 < width) {
                canvas.drawLine(f2, height, f2 + height, 0.0f, this.p);
                f2 += SocialPage.this.px(20.0f);
            }
            this.p.setColor(-1);
            String optString = this.cl.optString("motto");
            float px = SocialPage.this.px(14.0f) + SocialPage.this.px(22.0f) + (optString.isEmpty() ? 0 : SocialPage.this.px(16.0f));
            float px2 = (height - SocialPage.this.px(52.0f)) - px;
            float f3 = 0.04f * height;
            float min = Math.min(0.46f * width * 1.16f, Math.max(SocialPage.this.px(34.0f), (px2 - f3) - SocialPage.this.px(6.0f)));
            float f4 = min / 1.16f;
            float sin = (((float) Math.sin(SocialViews.phase() * 3.141592653589793d * 2.0d)) * 0.025f) + 1.0f;
            float f5 = f4 * sin;
            SocialViews.Hex.draw(canvas, SocialPage.this.ctx, f - (f5 / 2.0f), f3, f5, f4 * 1.16f * sin, this.cl.optInt("emblem"), this.cl.optInt("color"), this.p, this.r, this.path);
            float px3 = f3 + min + SocialPage.this.px(14.0f);
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextAlign(Paint.Align.CENTER);
            this.tp.setTextSize(SocialPage.this.px(10.0f));
            this.tp.setLetterSpacing(0.28f);
            this.tp.setColor(SocialPage.mix(clanColor, -1, 0.25f));
            canvas.drawText(TextUtils.ellipsize("[ " + this.cl.optString("tag") + " ] · " + this.cl.optString("rank", "Отряд").toUpperCase(SocialViews.RU) + " · " + (this.cl.optBoolean("open") ? "ВХОД СВОБОДНЫЙ" : "ПО ЗАЯВКАМ"), this.tp, width - SocialPage.this.px(14.0f), TextUtils.TruncateAt.END).toString(), f, px3, this.tp);
            this.tp.setLetterSpacing(0.05f);
            this.tp.setTextSize((float) SocialPage.this.px(20.0f));
            this.tp.setColor(-1186094);
            this.tp.setShadowLayer((float) SocialPage.this.px(4.0f), 0.0f, (float) SocialPage.this.px(2.0f), -16777216);
            float px4 = px3 + ((float) SocialPage.this.px(22.0f));
            canvas.drawText(TextUtils.ellipsize(this.cl.optString("name"), this.tp, width - ((float) SocialPage.this.px(16.0f)), TextUtils.TruncateAt.END).toString(), f, px4, this.tp);
            this.tp.clearShadowLayer();
            if (!optString.isEmpty()) {
                this.tp.setTypeface(SocialArt.COND_IT);
                this.tp.setLetterSpacing(0.0f);
                this.tp.setTextSize(SocialPage.this.px(12.0f));
                this.tp.setColor(-3159884);
                canvas.drawText(TextUtils.ellipsize("«" + optString + "»", this.tp, width - SocialPage.this.px(16.0f), TextUtils.TruncateAt.END).toString(), f, px4 + SocialPage.this.px(16.0f), this.tp);
            }
            float px5 = height - SocialPage.this.px(12.0f);
            this.p.setColor(452984831);
            canvas.drawRect(SocialPage.this.px(12.0f), px5 - SocialPage.this.px(36.0f), width - SocialPage.this.px(12.0f), px5 - SocialPage.this.px(35.0f), this.p);
            String[] strArr = {String.valueOf(this.cl.optInt("members")), String.valueOf(this.cl.optInt("online")), String.valueOf(this.cl.optInt("level", 1)), SocialPage.shortNum(this.cl.optLong("treasury"))};
            String[] strArr2 = {"БОЙЦОВ", "В СЕТИ", "УРОВЕНЬ", "КАЗНА"};
            this.tp.setTypeface(SocialArt.COND);
            int i = 0;
            while (i < 4) {
                float f6 = ((i + 0.5f) * width) / 4.0f;
                this.tp.setTextSize(SocialPage.this.px(16.0f));
                this.tp.setLetterSpacing(0.0f);
                this.tp.setColor((i != 1 || this.cl.optInt("online") <= 0) ? -1186094 : -9708437);
                canvas.drawText(strArr[i], f6, px5 - SocialPage.this.px(13.0f), this.tp);
                this.tp.setTextSize(SocialPage.this.px(8.5f));
                this.tp.setLetterSpacing(0.14f);
                this.tp.setColor(-7567756);
                canvas.drawText(strArr2[i], f6, px5, this.tp);
                i++;
            }
            this.tp.setTextAlign(Paint.Align.LEFT);
            int optInt = this.cl.optInt("frame");
            if (optInt > 0 && optInt < SocialArt.CLAN_FRAMES.length) {
                int i2 = SocialArt.CLAN_FRAMES[optInt];
                float sin2 = (float) ((Math.sin(SystemClock.uptimeMillis() / 600.0d) * 0.4d) + 0.6d);
                this.p.setShader(null);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(SocialPage.this.px(3.0f));
                this.p.setColor((((int) (sin2 * 192.0f)) << 24) | (i2 & 16777215));
                this.p.setMaskFilter(new BlurMaskFilter(SocialPage.this.px(6.0f), BlurMaskFilter.Blur.NORMAL));
                canvas.drawRoundRect(SocialPage.this.px(3.0f), SocialPage.this.px(3.0f), width - SocialPage.this.px(3.0f), height - SocialPage.this.px(3.0f), SocialPage.this.px(6.0f), SocialPage.this.px(6.0f), this.p);
                this.p.setMaskFilter(null);
                this.p.setStrokeWidth(SocialPage.this.px(1.5f));
                this.p.setColor(i2);
                canvas.drawRoundRect(SocialPage.this.px(3.0f), SocialPage.this.px(3.0f), width - SocialPage.this.px(3.0f), height - SocialPage.this.px(3.0f), SocialPage.this.px(6.0f), SocialPage.this.px(6.0f), this.p);
                this.p.setStyle(Paint.Style.FILL);
            }
            postInvalidateDelayed(60L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: buildClanEditor, reason: merged with bridge method [inline-methods] */
    public void m11126lambda$renderClan$392$rustalkertsSocialPage(final JSONObject jSONObject) {
        String optString;
        int i;
        boolean z = jSONObject == null;
        if (z) {
            this.edEmblem = 0;
            this.edColor = 1;
            this.edOpen = true;
        } else {
            this.edEmblem = jSONObject.optInt("emblem");
            this.edColor = jSONObject.optInt("color");
            this.edOpen = jSONObject.optBoolean("open");
        }
        FrameLayout panel = panel();
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setGravity(1);
        final SocialViews.Hex hex = new SocialViews.Hex(this.ctx, this.edEmblem, this.edColor);
        linearLayout2.addView(hex, new LinearLayout.LayoutParams(px(120.0f), px(140.0f)));
        SocialViews.Grid grid = new SocialViews.Grid(this.ctx, 20, px(26.0f));
        grid.fixedCols = 8;
        grid.gap = px(4.0f);
        final ArrayList arrayList = new ArrayList();
        final int i2 = 0;
        while (i2 < SocialArt.CLAN_COLORS.length) {
            ColorDot colorDot = new ColorDot(i2);
            colorDot.sel = i2 == this.edColor;
            arrayList.add(colorDot);
            colorDot.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda232
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10847lambda$buildClanEditor$453$rustalkertsSocialPage(i2, arrayList, hex, view);
                }
            });
            grid.addView(colorDot);
            i2++;
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(10.0f);
        linearLayout2.addView(grid, layoutParams);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(px(230.0f), -1));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(0);
        String str = "";
        final EditText field = field("Название клана", z ? "" : jSONObject.optString("name"), 24, false);
        if (z) {
            optString = "";
        } else {
            optString = jSONObject.optString("tag");
        }
        final EditText field2 = field("ТЕГ", optString, 5, false);
        field2.setInputType(4097);
        linearLayout4.addView(field, new LinearLayout.LayoutParams(0, px(46.0f), 1.0f));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(px(110.0f), px(46.0f));
        layoutParams2.leftMargin = px(8.0f);
        linearLayout4.addView(field2, layoutParams2);
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        linearLayout5.setOrientation(1);
        linearLayout5.addView(linearLayout4);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams3.topMargin = px(6.0f);
        linearLayout5.addView(header("Знак", null), layoutParams3);
        SocialViews.Grid grid2 = new SocialViews.Grid(this.ctx, 36, px(46.0f));
        grid2.fixedCols = 9;
        grid2.gap = px(4.0f);
        final ArrayList arrayList2 = new ArrayList();
        final int i3 = 0;
        while (i3 < SocialArt.SYMBOLS.length) {
            SymbolCell symbolCell = new SymbolCell(i3);
            symbolCell.sel = i3 == this.edEmblem;
            arrayList2.add(symbolCell);
            symbolCell.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda233
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10848lambda$buildClanEditor$454$rustalkertsSocialPage(i3, arrayList2, hex, view);
                }
            });
            grid2.addView(symbolCell);
            i3++;
        }
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams4.topMargin = px(5.0f);
        linearLayout5.addView(grid2, layoutParams4);
        if (!z) {
            str = jSONObject.optString("motto");
        }
        final EditText field3 = field("Девиз клана (можно пусто)", str, 120, false);
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, px(46.0f));
        layoutParams5.topMargin = px(8.0f);
        linearLayout5.addView(field3, layoutParams5);
        LinearLayout linearLayout6 = new LinearLayout(this.ctx);
        linearLayout6.setOrientation(0);
        final TextView[] textViewArr = {chip("Вход свободный", this.edOpen, null), chip("По заявкам", !this.edOpen, null)};
        textViewArr[0].setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda234
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10849lambda$buildClanEditor$455$rustalkertsSocialPage(textViewArr, view);
            }
        });
        textViewArr[1].setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda235
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10850lambda$buildClanEditor$456$rustalkertsSocialPage(textViewArr, view);
            }
        });
        linearLayout6.addView(textViewArr[0]);
        linearLayout6.addView(textViewArr[1]);
        LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams6.topMargin = px(8.0f);
        linearLayout5.addView(linearLayout6, layoutParams6);
        if (z) {
            i = 0;
        } else {
            TextView text = text("Распустить клан…", 13.0f, -1747126, true);
            i = 0;
            text.setPadding(0, px(18.0f), 0, px(8.0f));
            text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda236
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10853lambda$buildClanEditor$459$rustalkertsSocialPage(jSONObject, view);
                }
            });
            linearLayout5.addView(text);
        }
        linearLayout3.addView(scroll(linearLayout5), new LinearLayout.LayoutParams(-1, i, 1.0f));
        final SocialViews.Plate plate = new SocialViews.Plate(this.ctx, z ? "Основать клан" : "Сохранить", true);
        final boolean z2 = z;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda237
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10856lambda$buildClanEditor$462$rustalkertsSocialPage(z2, field, field2, field3, plate, view);
            }
        });
        LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, px(50.0f));
        layoutParams7.topMargin = px(4.0f);
        linearLayout3.addView(plate, layoutParams7);
        LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(0, -1, 1.0f);
        layoutParams8.leftMargin = px(14.0f);
        linearLayout.addView(linearLayout3, layoutParams8);
        panel.addView(linearLayout);
        setScreen(panel);
    }

    /* renamed from: lambda$buildClanEditor$453$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10847lambda$buildClanEditor$453$rustalkertsSocialPage(int i, List list, SocialViews.Hex hex, View view) {
        this.edColor = i;
        Iterator it = list.iterator();
        while (it.hasNext()) {
            ColorDot colorDot = (ColorDot) it.next();
            colorDot.sel = colorDot.idx == i;
            colorDot.invalidate();
        }
        hex.set(this.edEmblem, this.edColor);
    }

    /* renamed from: lambda$buildClanEditor$454$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10848lambda$buildClanEditor$454$rustalkertsSocialPage(int i, List list, SocialViews.Hex hex, View view) {
        this.edEmblem = i;
        Iterator it = list.iterator();
        while (it.hasNext()) {
            SymbolCell symbolCell = (SymbolCell) it.next();
            symbolCell.sel = symbolCell.idx == i;
            symbolCell.invalidate();
        }
        hex.set(this.edEmblem, this.edColor);
    }

    /* renamed from: lambda$buildClanEditor$455$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10849lambda$buildClanEditor$455$rustalkertsSocialPage(TextView[] textViewArr, View view) {
        this.edOpen = true;
        restyleChip(textViewArr[0], true);
        restyleChip(textViewArr[1], false);
    }

    /* renamed from: lambda$buildClanEditor$456$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10850lambda$buildClanEditor$456$rustalkertsSocialPage(TextView[] textViewArr, View view) {
        this.edOpen = false;
        restyleChip(textViewArr[0], false);
        restyleChip(textViewArr[1], true);
    }

    /* renamed from: lambda$buildClanEditor$459$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10853lambda$buildClanEditor$459$rustalkertsSocialPage(final JSONObject jSONObject, View view) {
        confirm("Распустить клан «" + jSONObject.optString("name") + "»? Все бойцы станут свободными, земли и казна пропадут.", "Распустить", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda165
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10852lambda$buildClanEditor$458$rustalkertsSocialPage(jSONObject);
            }
        });
    }

    /* renamed from: lambda$buildClanEditor$458$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10852lambda$buildClanEditor$458$rustalkertsSocialPage(JSONObject jSONObject) {
        confirm("Точно распустить «" + jSONObject.optString("name") + "»? Вернуть клан будет нельзя.", "Да, распустить", new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda390
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10851lambda$buildClanEditor$457$rustalkertsSocialPage();
            }
        });
    }

    /* renamed from: lambda$buildClanEditor$457$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10851lambda$buildClanEditor$457$rustalkertsSocialPage() {
        clanAction(SocialApi.body("action", "disband"), "Клан распущен");
    }

    /* renamed from: lambda$buildClanEditor$462$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10856lambda$buildClanEditor$462$rustalkertsSocialPage(final boolean z, EditText editText, EditText editText2, EditText editText3, final SocialViews.Plate plate, View view) {
        hideKeyboard();
        JSONObject body = z ? SocialApi.body("action", "create", "name", editText.getText().toString().trim(), "tag", editText2.getText().toString().trim(), "emblem", Integer.valueOf(this.edEmblem), "color", Integer.valueOf(this.edColor), "motto", editText3.getText().toString().trim(), "open", Boolean.valueOf(this.edOpen)) : SocialApi.body("action", "update", "name", editText.getText().toString().trim(), "tag", editText2.getText().toString().trim(), "emblem", Integer.valueOf(this.edEmblem), "color", Integer.valueOf(this.edColor), "motto", editText3.getText().toString().trim(), "open", Boolean.valueOf(this.edOpen));
        plate.busy = true;
        plate.invalidate();
        call(true, "clan", body, new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda418
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10855lambda$buildClanEditor$461$rustalkertsSocialPage(plate, z, reply);
            }
        });
    }

    /* renamed from: lambda$buildClanEditor$461$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10855lambda$buildClanEditor$461$rustalkertsSocialPage(SocialViews.Plate plate, boolean z, final ShopApi.Reply reply) {
        plate.busy = false;
        plate.invalidate();
        if (reply == null) {
            toast("Нет связи с сервером", false);
            return;
        }
        if (!reply.ok()) {
            toast(SocialApi.error(reply), false);
            return;
        }
        toast(z ? "Клан основан. Зовите бойцов!" : "Клан обновлён", true);
        loadMe(true);
        this.stack.clear();
        this.liveReturnDepth = -1;
        this.current = null;
        JSONObject optJSONObject = reply.body.optJSONObject("clan");
        if (optJSONObject != null && this.me != null) {
            try {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("id", optJSONObject.optString("id"));
                jSONObject.put("name", optJSONObject.optString("name"));
                jSONObject.put("tag", optJSONObject.optString("tag"));
                jSONObject.put("color", optJSONObject.optInt("color"));
                jSONObject.put("emblem", optJSONObject.optInt("emblem"));
                jSONObject.put("role", "leader");
                this.me.put("clan", jSONObject);
            } catch (Exception unused) {
            }
        }
        final String optString = optJSONObject != null ? optJSONObject.optString("id") : null;
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda293
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10854lambda$buildClanEditor$460$rustalkertsSocialPage(optString, reply);
            }
        });
    }

    /* renamed from: lambda$buildClanEditor$460$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10854lambda$buildClanEditor$460$rustalkertsSocialPage(String str, ShopApi.Reply reply) {
        if (str != null) {
            renderClan(reply.body);
        } else {
            buildClanList();
        }
    }

    private final class ColorDot extends View {
        final int idx;
        private final Paint p;
        boolean sel;

        ColorDot(int i) {
            super(SocialPage.this.ctx);
            this.p = new Paint(1);
            this.idx = i;
            setClickable(true);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float min = (Math.min(getWidth(), getHeight()) / 2.0f) - SocialPage.this.px(3.0f);
            this.p.setColor(SocialArt.clanColor(this.idx));
            canvas.drawCircle(getWidth() / 2.0f, getHeight() / 2.0f, (this.sel ? 0.72f : 0.86f) * min, this.p);
            if (this.sel) {
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(SocialPage.this.px(2.0f));
                this.p.setColor(-1186094);
                canvas.drawCircle(getWidth() / 2.0f, getHeight() / 2.0f, min, this.p);
                this.p.setStyle(Paint.Style.FILL);
            }
        }
    }

    private final class SymbolCell extends View {
        final int idx;
        private final Paint p;
        private final RectF r;
        boolean sel;

        SymbolCell(int i) {
            super(SocialPage.this.ctx);
            this.p = new Paint(3);
            this.r = new RectF();
            this.idx = i;
            setClickable(true);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            this.r.set(SocialPage.this.px(1.0f), SocialPage.this.px(1.0f), width - SocialPage.this.px(1.0f), height - SocialPage.this.px(1.0f));
            this.p.setColor(this.sel ? -14016494 : -15593200);
            canvas.drawRoundRect(this.r, SocialPage.this.px(4.0f), SocialPage.this.px(4.0f), this.p);
            if (this.sel) {
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(SocialPage.this.px(1.6f));
                this.p.setColor(-1006284);
                canvas.drawRoundRect(this.r, SocialPage.this.px(4.0f), SocialPage.this.px(4.0f), this.p);
                this.p.setStyle(Paint.Style.FILL);
            }
            float min = Math.min(width, height) * 0.3f;
            float f = width / 2.0f;
            float f2 = height / 2.0f;
            this.r.set(f - min, f2 - min, f + min, f2 + min);
            this.p.setColor(-1);
            SocialArt.tinted(canvas, SocialArt.symbol(SocialPage.this.ctx, this.idx), this.r, this.sel ? SocialArt.clanColor(SocialPage.this.edColor) : -7370122, this.p);
        }
    }

    private void buildEditor(final boolean z) {
        this.tab = 1;
        this.tabs.sel = 1;
        this.tabs.invalidate();
        JSONObject jSONObject = this.me;
        this.edPortrait = jSONObject != null ? jSONObject.optInt("portrait", TAB_COOP) : this.edPortrait;
        JSONObject jSONObject2 = this.me;
        this.edFaction = jSONObject2 != null ? jSONObject2.optString("faction", "loner") : this.edFaction;
        FrameLayout panel = panel();
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.addView(header("Выберите лицо", "230 сталкеров"));
        LiveArt.Plate size = new LiveArt.Plate(this.ctx, "amber", (z && this.me == null) ? "СВОЙ АВАТАР — ПОСЛЕ СОЗДАНИЯ" : "НАРИСОВАТЬ СВОЙ АВАТАР").icon("star").size(13.0f);
        if (!z || this.me != null) {
            size.price(150);
        }
        size.pulse = this.me != null;
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(44.0f));
        layoutParams.topMargin = px(6.0f);
        linearLayout2.addView(size, layoutParams);
        final SocialViews.Grid grid = new SocialViews.Grid(this.ctx, 50, 0);
        grid.fixedCols = TAB_COOP;
        grid.gap = px(5.0f);
        final SocialViews.Avatar avatar = new SocialViews.Avatar(this.ctx, 2, this.edPortrait);
        size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda57
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10874lambda$buildEditor$464$rustalkertsSocialPage(avatar, grid, view);
            }
        });
        final ArrayList arrayList = new ArrayList();
        final int i = 1;
        while (i <= 230) {
            SocialViews.Avatar avatar2 = new SocialViews.Avatar(this.ctx, 0, i);
            avatar2.selected = i == this.edPortrait;
            avatar2.setClickable(true);
            arrayList.add(avatar2);
            avatar2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda58
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10875lambda$buildEditor$465$rustalkertsSocialPage(i, arrayList, avatar, view);
                }
            });
            grid.addView(avatar2);
            i++;
        }
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams2.topMargin = px(7.0f);
        linearLayout2.addView(scroll(grid), layoutParams2);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -1, 1.0f));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(0);
        linearLayout4.addView(avatar, new LinearLayout.LayoutParams(px(150.0f), px(106.0f)));
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        linearLayout5.setOrientation(1);
        TextView text = text("ПОЗЫВНОЙ", 9.0f, -1006284, true);
        text.setLetterSpacing(0.22f);
        linearLayout5.addView(text);
        JSONObject jSONObject3 = this.me;
        final EditText field = field("3–16 букв", jSONObject3 != null ? jSONObject3.optString("nick") : "", 16, true);
        linearLayout5.addView(field, new LinearLayout.LayoutParams(-1, px(44.0f)));
        TextView text2 = text("О СЕБЕ", 9.0f, -1006284, true);
        text2.setLetterSpacing(0.22f);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams3.topMargin = px(3.0f);
        linearLayout5.addView(text2, layoutParams3);
        JSONObject jSONObject4 = this.me;
        final EditText field2 = field("Пара слов (можно пусто)", jSONObject4 != null ? jSONObject4.optString("bio") : "", 80, false);
        linearLayout5.addView(field2, new LinearLayout.LayoutParams(-1, px(42.0f)));
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams4.leftMargin = px(10.0f);
        linearLayout4.addView(linearLayout5, layoutParams4);
        LinearLayout linearLayout6 = new LinearLayout(this.ctx);
        linearLayout6.setOrientation(1);
        linearLayout6.addView(linearLayout4);
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams5.topMargin = px(7.0f);
        linearLayout6.addView(header("Группировка", null), layoutParams5);
        SocialViews.Grid grid2 = new SocialViews.Grid(this.ctx, 100, px(34.0f));
        grid2.fixedCols = 3;
        grid2.gap = px(5.0f);
        final ArrayList arrayList2 = new ArrayList();
        for (int i2 = 0; i2 < SocialArt.FACTIONS.length; i2++) {
            FactionChip factionChip = new FactionChip(i2);
            factionChip.sel = SocialArt.FACTIONS[i2].equals(this.edFaction);
            arrayList2.add(factionChip);
            final String str = SocialArt.FACTIONS[i2];
            factionChip.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda59
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m10876lambda$buildEditor$466$rustalkertsSocialPage(str, arrayList2, view);
                }
            });
            grid2.addView(factionChip);
        }
        LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams6.topMargin = px(5.0f);
        linearLayout6.addView(grid2, layoutParams6);
        this.googleBox = null;
        if (!z && this.googleOn) {
            LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams7.topMargin = px(7.0f);
            linearLayout6.addView(header("Аккаунт Гугл", null), layoutParams7);
            LinearLayout linearLayout7 = new LinearLayout(this.ctx);
            this.googleBox = linearLayout7;
            linearLayout7.setOrientation(1);
            linearLayout6.addView(this.googleBox);
            fillGoogle();
        }
        this.tgBox = null;
        if (!z) {
            LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams8.topMargin = px(7.0f);
            linearLayout6.addView(header("Телеграм", null), layoutParams8);
            LinearLayout linearLayout8 = new LinearLayout(this.ctx);
            this.tgBox = linearLayout8;
            linearLayout8.setOrientation(1);
            linearLayout6.addView(this.tgBox);
            fillTg();
        }
        linearLayout3.addView(scroll(linearLayout6), new LinearLayout.LayoutParams(-1, 0, 1.0f));
        final SocialViews.Plate plate = new SocialViews.Plate(this.ctx, z ? "В Зону" : "Сохранить", true);
        plate.textDp = 17.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda60
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10878lambda$buildEditor$468$rustalkertsSocialPage(field, plate, field2, z, view);
            }
        });
        LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(-1, px(50.0f));
        layoutParams9.topMargin = px(4.0f);
        linearLayout3.addView(plate, layoutParams9);
        LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(0, -1, 1.05f);
        layoutParams10.leftMargin = px(14.0f);
        linearLayout.addView(linearLayout3, layoutParams10);
        panel.addView(linearLayout);
        setScreen(panel);
    }

    /* renamed from: lambda$buildEditor$464$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10874lambda$buildEditor$464$rustalkertsSocialPage(final SocialViews.Avatar avatar, final SocialViews.Grid grid, View view) {
        if (this.me == null) {
            toast("Сначала сохраните сталкера — потом мастерская", false);
            return;
        }
        hideKeyboard();
        Context context = this.ctx;
        FrameLayout frameLayout = this.root;
        String str = this.edFaction;
        final Host host = this.host;
        Objects.requireNonNull(host);
        AvatarForge.open(context, frameLayout, str, new Consumer() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda501
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                SocialPage.Host.this.pickImage((Consumer) obj);
            }
        }, new AvatarForge.Done() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda502
            @Override // ru.stalker.ts.AvatarForge.Done
            public final void wear(int i) {
                SocialPage.this.m10873lambda$buildEditor$463$rustalkertsSocialPage(avatar, grid, i);
            }
        });
    }

    /* renamed from: lambda$buildEditor$463$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10873lambda$buildEditor$463$rustalkertsSocialPage(SocialViews.Avatar avatar, SocialViews.Grid grid, int i) {
        this.edPortrait = i;
        avatar.set(i);
        for (int i2 = 0; i2 < grid.getChildCount(); i2++) {
            if (grid.getChildAt(i2) instanceof SocialViews.Avatar) {
                ((SocialViews.Avatar) grid.getChildAt(i2)).selected = false;
                grid.getChildAt(i2).invalidate();
            }
        }
        try {
            this.me.put("portrait", i);
        } catch (JSONException unused) {
        }
        this.top.portrait = i;
        this.top.invalidate();
    }

    /* renamed from: lambda$buildEditor$465$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10875lambda$buildEditor$465$rustalkertsSocialPage(int i, List list, SocialViews.Avatar avatar, View view) {
        this.edPortrait = i;
        Iterator it = list.iterator();
        while (it.hasNext()) {
            SocialViews.Avatar avatar2 = (SocialViews.Avatar) it.next();
            avatar2.selected = avatar2.portrait == i;
            avatar2.invalidate();
        }
        avatar.set(i);
    }

    /* renamed from: lambda$buildEditor$466$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10876lambda$buildEditor$466$rustalkertsSocialPage(String str, List list, View view) {
        this.edFaction = str;
        Iterator it = list.iterator();
        while (it.hasNext()) {
            FactionChip factionChip = (FactionChip) it.next();
            factionChip.sel = SocialArt.FACTIONS[factionChip.idx].equals(str);
            factionChip.invalidate();
        }
    }

    /* renamed from: lambda$buildEditor$468$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10878lambda$buildEditor$468$rustalkertsSocialPage(EditText editText, final SocialViews.Plate plate, EditText editText2, final boolean z, View view) {
        hideKeyboard();
        final String trim = editText.getText().toString().trim();
        if (trim.length() < 3) {
            toast("Позывной — от 3 букв", false);
            return;
        }
        plate.busy = true;
        plate.invalidate();
        call(true, "me", SocialApi.body("nick", trim, "bio", editText2.getText().toString().trim(), "faction", this.edFaction, "portrait", Integer.valueOf(this.edPortrait), "w", ShopApi.wallet(this.ctx)), new Reply() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda243
            @Override // ru.stalker.ts.SocialPage.Reply
            public final void done(ShopApi.Reply reply) {
                SocialPage.this.m10877lambda$buildEditor$467$rustalkertsSocialPage(plate, z, trim, reply);
            }
        });
    }

    /* renamed from: lambda$buildEditor$467$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10877lambda$buildEditor$467$rustalkertsSocialPage(SocialViews.Plate plate, boolean z, String str, ShopApi.Reply reply) {
        String str2;
        plate.busy = false;
        plate.invalidate();
        if (reply == null) {
            toast("Нет связи с сервером", false);
            return;
        }
        if (!reply.ok()) {
            toast(SocialApi.error(reply), false);
            return;
        }
        this.me = reply.body.optJSONObject("profile");
        setCounters(reply.body.optJSONObject("counters"));
        SocialViews.TopBar topBar = this.top;
        JSONObject jSONObject = this.me;
        topBar.nick = jSONObject == null ? null : jSONObject.optString("nick");
        SocialViews.TopBar topBar2 = this.top;
        JSONObject jSONObject2 = this.me;
        topBar2.portrait = jSONObject2 == null ? 1 : jSONObject2.optInt("portrait", 1);
        this.top.invalidate();
        if (z) {
            str2 = "Добро пожаловать в Зону, " + str + "!";
        } else {
            str2 = "Досье обновлено";
        }
        toast(str2, true);
        SocialApi.pokePresence();
        this.zone = null;
        if (z) {
            m11078lambda$new$0$rustalkertsSocialPage(0);
        } else {
            m11078lambda$new$0$rustalkertsSocialPage(1);
        }
    }

    private final class FactionChip extends View {
        final int idx;
        private final Paint p;
        private final RectF r;
        boolean sel;
        private final TextPaint tp;

        FactionChip(int i) {
            super(SocialPage.this.ctx);
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.idx = i;
            setClickable(true);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            int i = SocialArt.FACTION_COLORS[this.idx];
            this.r.set(SocialPage.this.px(0.5f), SocialPage.this.px(0.5f), width - SocialPage.this.px(0.5f), height - SocialPage.this.px(0.5f));
            this.p.setShader(this.sel ? new LinearGradient(0.0f, 0.0f, width, 0.0f, (16777215 & i) | 1342177280, 268435456, Shader.TileMode.CLAMP) : null);
            this.p.setColor(1493172224);
            canvas.drawRoundRect(this.r, SocialPage.this.px(2.0f), SocialPage.this.px(2.0f), this.p);
            this.p.setShader(null);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(SocialPage.this.px(this.sel ? 1.4f : 1.0f));
            Paint paint = this.p;
            if (!this.sel) {
                i = 352321535;
            }
            paint.setColor(i);
            canvas.drawRoundRect(this.r, SocialPage.this.px(2.0f), SocialPage.this.px(2.0f), this.p);
            this.p.setStyle(Paint.Style.FILL);
            float px = height - SocialPage.this.px(8.0f);
            this.r.set(SocialPage.this.px(5.0f), SocialPage.this.px(4.0f), SocialPage.this.px(5.0f) + px, SocialPage.this.px(4.0f) + px);
            this.p.setColor(-1);
            this.p.setAlpha(this.sel ? 255 : 170);
            SocialArt.fit(canvas, SocialArt.patch(SocialPage.this.ctx, SocialArt.FACTIONS[this.idx]), this.r, this.p);
            this.p.setAlpha(255);
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextSize(SocialPage.this.px(11.0f));
            this.tp.setLetterSpacing(0.05f);
            this.tp.setColor(this.sel ? -1186094 : -7567756);
            canvas.drawText(TextUtils.ellipsize(SocialArt.FACTION_NAMES[this.idx], this.tp, (width - px) - SocialPage.this.px(16.0f), TextUtils.TruncateAt.END).toString(), px + SocialPage.this.px(11.0f), (height / 2.0f) - ((this.tp.descent() + this.tp.ascent()) / 2.0f), this.tp);
        }
    }

    private void buildNeedProfile(String str, String str2) {
        FrameLayout panel = panel();
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(17);
        TextView text = text(str.toUpperCase(SocialViews.RU), 22.0f, -1186094, true);
        text.setLetterSpacing(0.16f);
        text.setGravity(17);
        linearLayout.addView(text);
        TextView text2 = text(str2, 13.0f, -3159884, false);
        text2.setGravity(17);
        text2.setPadding(px(30.0f), px(8.0f), px(30.0f), px(14.0f));
        linearLayout.addView(text2);
        SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Создать сталкера", true);
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda148
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10912lambda$buildNeedProfile$470$rustalkertsSocialPage(view);
            }
        });
        linearLayout.addView(plate, new LinearLayout.LayoutParams(px(260.0f), px(50.0f)));
        panel.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        setScreen(panel);
    }

    /* renamed from: lambda$buildNeedProfile$469$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10911lambda$buildNeedProfile$469$rustalkertsSocialPage() {
        buildEditor(true);
    }

    /* renamed from: lambda$buildNeedProfile$470$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10912lambda$buildNeedProfile$470$rustalkertsSocialPage(View view) {
        go(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda61
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m10911lambda$buildNeedProfile$469$rustalkertsSocialPage();
            }
        });
    }

    private void ratingRulesDialog() {
        ratingRulesDialog(null);
    }

    private void ratingRulesDialog(String str) {
        LinearLayout dialogBox = dialogBox("Рейтинг и моды", null);
        String ratingRules = SocialApi.ratingRules(false);
        if (str != null && !str.isEmpty()) {
            ratingRules = "У вас: " + str + "\n\n" + ratingRules;
        }
        TextView text = text(ratingRules, 12.5f, -3159884, false);
        text.setPadding(0, px(6.0f), 0, px(4.0f));
        ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.addView(text);
        dialogBox.addView(scrollView, new LinearLayout.LayoutParams(-1, (int) (this.ctx.getResources().getDisplayMetrics().heightPixels * 0.55f)));
        SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Понятно", true);
        plate.textDp = 13.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda209
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11114lambda$ratingRulesDialog$471$rustalkertsSocialPage(view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(44.0f));
        layoutParams.topMargin = px(10.0f);
        dialogBox.addView(plate, layoutParams);
        showLayer(dialogBox);
    }

    /* renamed from: lambda$ratingRulesDialog$471$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11114lambda$ratingRulesDialog$471$rustalkertsSocialPage(View view) {
        closeLayer();
    }

    private LinearLayout dialogBox(String str, String str2) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(px(22.0f), px(18.0f), px(22.0f), px(18.0f));
        linearLayout.setBackground(new DialogBg());
        linearLayout.setClickable(true);
        TextView text = text(str, 18.0f, -1186094, true);
        text.setLetterSpacing(0.04f);
        linearLayout.addView(text);
        if (str2 != null) {
            TextView text2 = text(str2, 13.0f, -3159884, false);
            text2.setPadding(0, px(6.0f), 0, px(4.0f));
            linearLayout.addView(text2);
        }
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pickMpMode() {
        fetchMpList();
        LinearLayout dialogBox = dialogBox("Сетевая игра (проба)", "Выберите режим. Бой только по приглашению: позовите соперников из друзей. Сетевых карт, которых нет в вашей копии игры, лаунчер скачает с нашего сервера.");
        for (final String[] strArr : GameFiles.MP_TYPES) {
            SocialViews.Plate plate = new SocialViews.Plate(this.ctx, strArr[1], false);
            plate.textDp = 13.0f;
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda335
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11110lambda$pickMpMode$472$rustalkertsSocialPage(strArr, view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(42.0f));
            layoutParams.topMargin = px(8.0f);
            dialogBox.addView(plate, layoutParams);
        }
        showLayer(dialogBox);
    }

    /* renamed from: lambda$pickMpMode$472$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11110lambda$pickMpMode$472$rustalkertsSocialPage(String[] strArr, View view) {
        m11108lambda$pickMpMap$475$rustalkertsSocialPage(strArr[0]);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: pickMpMap, reason: merged with bridge method [inline-methods] */
    public void m11108lambda$pickMpMap$475$rustalkertsSocialPage(final String str) {
        String str2;
        File gameDir = this.host.gameDir();
        List<String> mpMapsAll = GameFiles.mpMapsAll(str);
        List<String> missing = MpMaps.missing(gameDir, mpMapsAll);
        LinearLayout dialogBox = dialogBox(GameFiles.mpTypeName(str), missing.isEmpty() ? "Выберите карту" : "Выберите карту. Карты со стрелкой скачаются с нашего сервера при выборе.");
        SocialViews.Grid grid = new SocialViews.Grid(this.ctx, 150, px(42.0f));
        grid.gap = px(6.0f);
        Iterator<String> it = mpMapsAll.iterator();
        while (true) {
            str2 = "";
            if (!it.hasNext()) {
                break;
            }
            final String next = it.next();
            Context context = this.ctx;
            if (missing.contains(next)) {
                str2 = "↓ ";
            }
            SocialViews.Plate plate = new SocialViews.Plate(context, str2 + GameFiles.dmMapName(next), false);
            plate.textDp = 12.0f;
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda155
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11107lambda$pickMpMap$474$rustalkertsSocialPage(next, str, view);
                }
            });
            grid.addView(plate);
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(8.0f);
        dialogBox.addView(grid, layoutParams);
        final List<String> missing2 = MpMaps.missing(gameDir, GameFiles.mpMapsAll("dm"));
        if (!missing2.isEmpty()) {
            long bytes = MpMaps.bytes(missing2);
            Context context2 = this.ctx;
            if (bytes > 0) {
                str2 = " · " + MpMaps.size(bytes);
            }
            SocialViews.Plate plate2 = new SocialViews.Plate(context2, "Скачать все карты" + str2, false);
            plate2.textDp = 12.0f;
            plate2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda156
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11109lambda$pickMpMap$476$rustalkertsSocialPage(missing2, str, view);
                }
            });
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, px(40.0f));
            layoutParams2.topMargin = px(10.0f);
            dialogBox.addView(plate2, layoutParams2);
        }
        showLayer(dialogBox);
    }

    /* renamed from: lambda$pickMpMap$474$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11107lambda$pickMpMap$474$rustalkertsSocialPage(final String str, final String str2, View view) {
        withMpMaps(Collections.singletonList(str), new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda159
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11106lambda$pickMpMap$473$rustalkertsSocialPage(str2, str);
            }
        });
    }

    /* renamed from: lambda$pickMpMap$473$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11106lambda$pickMpMap$473$rustalkertsSocialPage(String str, String str2) {
        coopAction(SocialApi.body("action", "create", "open", false, "mode", str + ":" + str2, "proto", 2), null);
    }

    /* renamed from: lambda$pickMpMap$476$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11109lambda$pickMpMap$476$rustalkertsSocialPage(List list, final String str, View view) {
        withMpMaps(list, new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda18
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11108lambda$pickMpMap$475$rustalkertsSocialPage(str);
            }
        });
    }

    private void fetchMpList() {
        if (MpMaps.cached() != null) {
            return;
        }
        final File gameDir = this.host.gameDir();
        new Thread(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda403
            @Override // java.lang.Runnable
            public final void run() {
                MpMaps.fetch(gameDir);
            }
        }, "mp-maps-list").start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void withMpMaps(List<String> list, Runnable runnable) {
        String str;
        File gameDir = this.host.gameDir();
        if (gameDir == null) {
            toast("Сначала установите игру", false);
            return;
        }
        List<String> missing = MpMaps.missing(gameDir, list);
        if (missing.isEmpty()) {
            closeLayerQuiet();
            runnable.run();
            return;
        }
        DownloadService.State state = DownloadService.state;
        if (state.running && !"mp".equals(state.mod)) {
            toast("Сейчас идёт другая загрузка — дождитесь её окончания", false);
            return;
        }
        StringBuilder sb = new StringBuilder();
        int i = 0;
        while (i < missing.size() && i < 3) {
            sb.append(i == 0 ? "«" : ", «");
            sb.append(GameFiles.dmMapName(missing.get(i)));
            sb.append((char) 187);
            i++;
        }
        if (missing.size() > 3) {
            sb.append(" и ещё ");
            sb.append(missing.size() - 3);
        }
        long bytes = MpMaps.bytes(missing);
        String str2 = missing.size() == 1 ? "Сетевая карта" : "Сетевые карты";
        String valueOf = String.valueOf(sb);
        if (bytes > 0) {
            str = " — " + MpMaps.size(bytes);
        } else {
            str = "";
        }
        LinearLayout dialogBox = dialogBox(str2, "Скачиваю с нашего сервера " + valueOf + str + ".");
        ModsPage.ProgressLine progressLine = new ModsPage.ProgressLine(this.ctx);
        progressLine.set(-1.0f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(6.0f));
        layoutParams.topMargin = px(12.0f);
        dialogBox.addView(progressLine, layoutParams);
        final TextView text = text("Получаю список карт…", 12.0f, -3159884, false);
        text.setPadding(0, px(8.0f), 0, 0);
        dialogBox.addView(text);
        SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Остановить", false);
        plate.textDp = 13.0f;
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, px(42.0f));
        layoutParams2.topMargin = px(14.0f);
        dialogBox.addView(plate, layoutParams2);
        final boolean[] zArr = {false};
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda379
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m11255lambda$withMpMaps$478$rustalkertsSocialPage(zArr, text, view);
            }
        });
        showLayer(dialogBox);
        if (!state.running) {
            this.host.startMpDownload(missing);
        }
        this.ui.postDelayed(new AnonymousClass27(dialogBox, progressLine, text, gameDir, missing, runnable, zArr, plate, list), 400L);
    }

    /* renamed from: lambda$withMpMaps$478$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11255lambda$withMpMaps$478$rustalkertsSocialPage(boolean[] zArr, TextView textView, View view) {
        if (DownloadService.state.running) {
            zArr[0] = true;
            this.ctx.startService(new Intent(this.ctx, (Class<?>) DownloadService.class).setAction("ru.stalker.ts.download.STOP"));
            textView.setText("Останавливаю…");
            return;
        }
        closeLayer();
    }

    /* renamed from: ru.stalker.ts.SocialPage$27, reason: invalid class name */
    class AnonymousClass27 implements Runnable {
        final /* synthetic */ ModsPage.ProgressLine val$bar;
        final /* synthetic */ SocialViews.Plate val$btn;
        final /* synthetic */ LinearLayout val$c;
        final /* synthetic */ File val$dir;
        final /* synthetic */ List val$maps;
        final /* synthetic */ List val$need;
        final /* synthetic */ TextView val$status;
        final /* synthetic */ boolean[] val$stopped;
        final /* synthetic */ Runnable val$then;

        AnonymousClass27(LinearLayout linearLayout, ModsPage.ProgressLine progressLine, TextView textView, File file, List list, Runnable runnable, boolean[] zArr, SocialViews.Plate plate, List list2) {
            this.val$c = linearLayout;
            this.val$bar = progressLine;
            this.val$status = textView;
            this.val$dir = file;
            this.val$need = list;
            this.val$then = runnable;
            this.val$stopped = zArr;
            this.val$btn = plate;
            this.val$maps = list2;
        }

        @Override // java.lang.Runnable
        public void run() {
            String str;
            if (this.val$c.getParent() == null) {
                return;
            }
            DownloadService.State state = DownloadService.state;
            long j = state.done;
            long j2 = state.total;
            if (state.running) {
                this.val$bar.set(j2 > 0 ? j / j2 : -1.0f);
                this.val$status.setText(j2 > 0 ? DownloadService.describe(state) : state.status);
                SocialPage.this.ui.postDelayed(this, 500L);
                return;
            }
            if (MpMaps.missing(this.val$dir, this.val$need).isEmpty()) {
                SocialPage.this.closeLayerQuiet();
                this.val$then.run();
                return;
            }
            this.val$bar.set(0.0f);
            TextView textView = this.val$status;
            if (this.val$stopped[0]) {
                str = "Загрузка остановлена. «Повторить» продолжит с того же места.";
            } else if (state.error != null) {
                str = "Не удалось скачать: " + state.error;
            } else {
                str = "Не удалось скачать карты.";
            }
            textView.setText(str);
            this.val$btn.setText("Повторить");
            SocialViews.Plate plate = this.val$btn;
            final List list = this.val$maps;
            final Runnable runnable = this.val$then;
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$27$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.AnonymousClass27.this.m11265lambda$run$0$rustalkertsSocialPage$27(list, runnable, view);
                }
            });
        }

        /* renamed from: lambda$run$0$ru-stalker-ts-SocialPage$27, reason: not valid java name */
        /* synthetic */ void m11265lambda$run$0$rustalkertsSocialPage$27(List list, Runnable runnable, View view) {
            SocialPage.this.withMpMaps(list, runnable);
        }
    }

    private void confirm(String str, String str2, final Runnable runnable) {
        LinearLayout dialogBox = dialogBox(str, null);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        SocialViews.Plate plate = new SocialViews.Plate(this.ctx, "Отмена", false);
        plate.textDp = 13.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda118
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10959lambda$confirm$479$rustalkertsSocialPage(view);
            }
        });
        linearLayout.addView(plate, new LinearLayout.LayoutParams(0, px(44.0f), 1.0f));
        SocialViews.Plate plate2 = new SocialViews.Plate(this.ctx, str2, true);
        plate2.textDp = 13.0f;
        plate2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda119
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SocialPage.this.m10960lambda$confirm$480$rustalkertsSocialPage(runnable, view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, px(44.0f), 1.0f);
        layoutParams.leftMargin = px(8.0f);
        linearLayout.addView(plate2, layoutParams);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.topMargin = px(14.0f);
        dialogBox.addView(linearLayout, layoutParams2);
        showLayer(dialogBox);
    }

    /* renamed from: lambda$confirm$479$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10959lambda$confirm$479$rustalkertsSocialPage(View view) {
        closeLayer();
    }

    /* renamed from: lambda$confirm$480$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m10960lambda$confirm$480$rustalkertsSocialPage(Runnable runnable, View view) {
        closeLayerQuiet();
        runnable.run();
    }

    private void showLayer(View view) {
        this.layer.removeAllViews();
        View view2 = new View(this.ctx);
        view2.setBackgroundColor(-1207959552);
        view2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda208
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                SocialPage.this.m11231lambda$showLayer$481$rustalkertsSocialPage(view3);
            }
        });
        this.layer.addView(view2, new FrameLayout.LayoutParams(-1, -1));
        this.layer.addView(view, new FrameLayout.LayoutParams(px(400.0f), -2, 17));
        this.layer.setVisibility(0);
        view2.setAlpha(0.0f);
        view2.animate().alpha(1.0f).setDuration(160L).start();
        view.setScaleX(0.94f);
        view.setScaleY(0.94f);
        view.setAlpha(0.0f);
        view.animate().scaleX(1.0f).scaleY(1.0f).alpha(1.0f).setDuration(200L).start();
    }

    /* renamed from: lambda$showLayer$481$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11231lambda$showLayer$481$rustalkertsSocialPage(View view) {
        closeLayer();
    }

    private void closeLayer() {
        if (this.layer.getVisibility() != 0) {
            return;
        }
        this.layer.animate().alpha(0.0f).setDuration(140L).withEndAction(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda249
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.closeLayerQuiet();
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void closeLayerQuiet() {
        this.layer.animate().cancel();
        this.layer.setAlpha(1.0f);
        this.layer.setVisibility(8);
        this.layer.removeAllViews();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toast(String str, boolean z) {
        this.toast.setText(str);
        this.toast.setTextColor(z ? -3868742 : -19290);
        this.toast.animate().cancel();
        this.toast.setVisibility(0);
        this.toast.setAlpha(0.0f);
        this.toast.setTranslationY(-px(16.0f));
        this.toast.animate().alpha(1.0f).translationY(0.0f).setDuration(220L).withEndAction(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda74
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11245lambda$toast$483$rustalkertsSocialPage();
            }
        }).start();
    }

    /* renamed from: lambda$toast$482$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11244lambda$toast$482$rustalkertsSocialPage() {
        this.toast.setVisibility(8);
    }

    /* renamed from: lambda$toast$483$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11245lambda$toast$483$rustalkertsSocialPage() {
        this.toast.animate().alpha(0.0f).setStartDelay(2400L).setDuration(260L).withEndAction(new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda149
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.this.m11244lambda$toast$482$rustalkertsSocialPage();
            }
        }).start();
    }

    private void hideKeyboard() {
        InputMethodManager inputMethodManager = (InputMethodManager) this.ctx.getSystemService("input_method");
        if (inputMethodManager != null) {
            inputMethodManager.hideSoftInputFromWindow(this.root.getWindowToken(), 0);
        }
        View findFocus = this.root.findFocus();
        if (findFocus != null) {
            findFocus.clearFocus();
        }
    }

    private final class Side {
        final FrameLayout box;
        final LinearLayout col;

        Side(String str, String str2, String str3, String str4) {
            FrameLayout frameLayout = new FrameLayout(SocialPage.this.ctx);
            this.box = frameLayout;
            LinearLayout linearLayout = new LinearLayout(SocialPage.this.ctx);
            this.col = linearLayout;
            frameLayout.setBackground(SocialPage.this.new HeroBg(str == null ? null : SocialArt.res(SocialPage.this.ctx, str)));
            linearLayout.setOrientation(1);
            linearLayout.setGravity(80);
            linearLayout.setPadding(SocialPage.this.px(12.0f), SocialPage.this.px(10.0f), SocialPage.this.px(12.0f), SocialPage.this.px(12.0f));
            TextView text = SocialPage.this.text(str2.toUpperCase(SocialViews.RU), 9.5f, -1006284, true);
            text.setLetterSpacing(0.2f);
            text.setSingleLine(true);
            text.setEllipsize(TextUtils.TruncateAt.END);
            text.setShadowLayer(SocialPage.this.px(4.0f), 0.0f, SocialPage.this.px(1.0f), -268435456);
            linearLayout.addView(text);
            TextView text2 = SocialPage.this.text(str3.toUpperCase(SocialViews.RU), 19.0f, -1186094, true);
            text2.setLetterSpacing(0.05f);
            text2.setShadowLayer(SocialPage.this.px(6.0f), 0.0f, SocialPage.this.px(1.0f), -268435456);
            SocialPage.this.fitLine(text2, 13.0f);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.topMargin = SocialPage.this.px(2.0f);
            linearLayout.addView(text2, layoutParams);
            if (str4 != null && !str4.isEmpty()) {
                TextView text3 = SocialPage.this.text(str4, 11.0f, -2568008, false);
                text3.setShadowLayer(SocialPage.this.px(4.0f), 0.0f, SocialPage.this.px(1.0f), -268435456);
                text3.setMaxLines(4);
                text3.setEllipsize(TextUtils.TruncateAt.END);
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams2.topMargin = SocialPage.this.px(3.0f);
                linearLayout.addView(text3, layoutParams2);
            }
            frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        }

        void add(View view, int i, int i2) {
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, i > 0 ? SocialPage.this.px(i) : -2);
            layoutParams.topMargin = SocialPage.this.px(i2);
            this.col.addView(view, layoutParams);
        }
    }

    private final class HeroBg extends Drawable {
        private final Bitmap bmp;
        private final Paint p = new Paint(3);
        private final RectF r = new RectF();
        private final RectF dst = new RectF();
        private final Path clip = new Path();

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

        HeroBg(Bitmap bitmap) {
            this.bmp = bitmap;
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            this.r.set(getBounds());
            float px = SocialPage.this.px(6.0f);
            canvas.save();
            this.clip.reset();
            this.clip.addRoundRect(this.r, px, px, Path.Direction.CW);
            canvas.clipPath(this.clip);
            this.p.setColor(-16053495);
            canvas.drawRect(this.r, this.p);
            if (this.bmp != null) {
                float max = Math.max(r0.width() / this.bmp.getWidth(), (r0.height() * 0.8f) / this.bmp.getHeight());
                float width = this.bmp.getWidth() * max;
                float height = this.bmp.getHeight() * max;
                float width2 = r0.left + ((r0.width() - width) / 2.0f);
                this.dst.set(width2, r0.top, width + width2, r0.top + height);
                canvas.drawBitmap(this.bmp, (Rect) null, this.dst, this.p);
            }
            this.p.setShader(new LinearGradient(0.0f, (r0.height() * 0.2f) + r0.top, 0.0f, r0.top + (r0.height() * 0.66f), 723721, -183825655, Shader.TileMode.CLAMP));
            canvas.drawRect(this.r, this.p);
            this.p.setShader(new LinearGradient(0.0f, r0.top, 0.0f, r0.top + SocialPage.this.px(40.0f), -2013265920, 0, Shader.TileMode.CLAMP));
            canvas.drawRect(this.r, this.p);
            this.p.setShader(null);
            canvas.restore();
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(SocialPage.this.px(1.0f));
            this.p.setColor(788529151);
            this.r.inset(SocialPage.this.px(0.5f), SocialPage.this.px(0.5f));
            canvas.drawRoundRect(this.r, px, px, this.p);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setShader(new LinearGradient(r0.left, 0.0f, r0.right, 0.0f, new int[]{0, -1006284, 0}, (float[]) null, Shader.TileMode.CLAMP));
            canvas.drawRect(r0.left + px, r0.top, r0.right - px, r0.top + SocialPage.this.px(2.0f), this.p);
            this.p.setShader(null);
        }
    }

    private LinearLayout statStrip(String[][] strArr, int[] iArr) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-1207433209);
        gradientDrawable.setCornerRadius(px(4.0f));
        gradientDrawable.setStroke(px(1.0f), 620756991);
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setPadding(0, px(6.0f), 0, px(6.0f));
        for (int i = 0; i < strArr.length; i++) {
            if (i > 0) {
                View view = new View(this.ctx);
                view.setBackgroundColor(620756991);
                linearLayout.addView(view, new LinearLayout.LayoutParams(px(1.0f), px(24.0f)));
            }
            String[] strArr2 = strArr[i];
            linearLayout.addView(miniStat(strArr2[0], strArr2[1], iArr[i], 17.0f), new LinearLayout.LayoutParams(0, -2, 1.0f));
        }
        return linearLayout;
    }

    private LinearLayout miniStat(String str, String str2, int i, float f) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(1);
        TextView text = text(str, f, i, true);
        text.setSingleLine(true);
        text.setGravity(17);
        linearLayout.addView(text, new LinearLayout.LayoutParams(-1, -2));
        TextView text2 = text(str2.toUpperCase(SocialViews.RU), Math.max(7.5f, f * 0.5f), -7567756, true);
        text2.setLetterSpacing(0.1f);
        text2.setSingleLine(true);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        text2.setGravity(17);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(2.0f);
        linearLayout.addView(text2, layoutParams);
        return linearLayout;
    }

    private LinearLayout splitHead(String str, String str2) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        View view = new View(this.ctx);
        view.setBackgroundColor(-1006284);
        linearLayout.addView(view, new LinearLayout.LayoutParams(px(3.0f), px(16.0f)));
        TextView text = text(str.toUpperCase(SocialViews.RU), 14.0f, -1186094, true);
        text.setLetterSpacing(0.12f);
        text.setSingleLine(true);
        linearLayout.addView(text, lpLeft(8));
        if (str2 != null) {
            linearLayout.addView(text(str2, 14.0f, -1006284, true), lpLeft(TAB_COOP));
        }
        linearLayout.addView(new View(this.ctx), new LinearLayout.LayoutParams(0, 1, 1.0f));
        linearLayout.setMinimumHeight(px(32.0f));
        return linearLayout;
    }

    private void segments(LinearLayout linearLayout, String[] strArr, int i, final IntConsumer intConsumer) {
        final TextView[] textViewArr = new TextView[strArr.length];
        final int i2 = 0;
        while (i2 < strArr.length) {
            TextView chip = chip(strArr[i2], i2 == i, null);
            textViewArr[i2] = chip;
            chip.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda321
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SocialPage.this.m11223lambda$segments$484$rustalkertsSocialPage(textViewArr, i2, intConsumer, view);
                }
            });
            linearLayout.addView(textViewArr[i2]);
            i2++;
        }
    }

    /* renamed from: lambda$segments$484$ru-stalker-ts-SocialPage, reason: not valid java name */
    /* synthetic */ void m11223lambda$segments$484$rustalkertsSocialPage(TextView[] textViewArr, int i, IntConsumer intConsumer, View view) {
        int i2 = 0;
        while (i2 < textViewArr.length) {
            restyleChip(textViewArr[i2], i2 == i);
            i2++;
        }
        intConsumer.accept(i);
    }

    private LinearLayout splitScreen(View view, View view2) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.addView(view, new LinearLayout.LayoutParams(px(250.0f), -1));
        FrameLayout panel = panel();
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.addView(view2, new LinearLayout.LayoutParams(-1, -2));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams.topMargin = px(6.0f);
        linearLayout2.addView(scroll(linearLayout3), layoutParams);
        panel.addView(linearLayout2);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -1, 1.0f);
        layoutParams2.leftMargin = px(6.0f);
        linearLayout.addView(panel, layoutParams2);
        setScreen(linearLayout);
        return linearLayout3;
    }

    private void clearList(LinearLayout linearLayout) {
        linearLayout.removeAllViews();
        if (linearLayout.getParent() instanceof ScrollView) {
            ((ScrollView) linearLayout.getParent()).scrollTo(0, 0);
        }
    }

    private SocialViews.Plate sideBtn(String str, boolean z, float f, final Runnable runnable) {
        SocialViews.Plate plate = new SocialViews.Plate(this.ctx, str, z);
        plate.textDp = f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda404
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        return plate;
    }

    private LinearLayout.LayoutParams wTop(int i) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(i);
        return layoutParams;
    }

    static String shortNum(long j) {
        if (j >= 1000000) {
            return String.format(SocialViews.RU, "%.1f млн", Double.valueOf(j / 1000000.0d)).replace(",0 ", " ");
        }
        if (j >= 10000) {
            return (j / 1000) + " тыс";
        }
        return ShopPage.fmt(j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public FrameLayout panel() {
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setBackground(new HubViews.Panel(this.ctx, false));
        frameLayout.setPadding(px(14.0f), px(12.0f), px(14.0f), px(12.0f));
        return frameLayout;
    }

    private FrameLayout glass() {
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setBackground(new PanelBg(-1207170038, -804845818));
        frameLayout.setPadding(px(13.0f), px(11.0f), px(13.0f), px(11.0f));
        return frameLayout;
    }

    private final class PanelBg extends Drawable {
        private final int c0;
        private final int c1;
        private final Paint p;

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

        PanelBg(SocialPage socialPage) {
            this(-435418102, -267974906);
        }

        PanelBg(int i, int i2) {
            this.p = new Paint(1);
            this.c0 = i;
            this.c1 = i2;
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            float px = SocialPage.this.px(5.0f);
            this.p.setShader(new LinearGradient(0.0f, bounds.top, 0.0f, bounds.bottom, this.c0, this.c1, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(bounds.left + px, bounds.top + px, bounds.right - px, bounds.bottom - px, SocialPage.this.px(4.0f), SocialPage.this.px(4.0f), this.p);
            this.p.setShader(null);
        }
    }

    private final class DialogBg extends Drawable {
        private final Paint p;
        private final RectF r;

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

        private DialogBg() {
            this.p = new Paint(3);
            this.r = new RectF();
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            this.r.set(getBounds());
            this.p.setColor(-183694326);
            canvas.drawRect(this.r.left + SocialPage.this.px(5.0f), this.r.top + SocialPage.this.px(5.0f), this.r.right - SocialPage.this.px(5.0f), this.r.bottom - SocialPage.this.px(5.0f), this.p);
            this.p.setColor(-1);
            SocialArt.nine(canvas, SocialArt.bmp(SocialPage.this.ctx, SocialArt.WINDOW[0]), SocialArt.WINDOW, this.r, SocialPage.this.px(0.2f), this.p);
        }
    }

    private final class Scrim extends Drawable {
        private final Paint p;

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

        private Scrim() {
            this.p = new Paint(1);
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            this.p.setColor(-1207696124);
            canvas.drawRect(bounds, this.p);
            this.p.setShader(new RadialGradient(bounds.exactCenterX(), bounds.exactCenterY(), Math.max(bounds.width(), bounds.height()) * 0.7f, new int[]{0, 0, -872415232}, new float[]{0.0f, 0.55f, 1.0f}, Shader.TileMode.CLAMP));
            canvas.drawRect(bounds, this.p);
            this.p.setShader(null);
        }
    }

    private final class LeftBar extends Drawable {
        final int color;
        private final Paint p = new Paint();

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

        LeftBar(int i) {
            this.color = i;
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            this.p.setColor(this.color);
            canvas.drawRect(bounds.left, bounds.top, bounds.left + SocialPage.this.px(2.0f), bounds.bottom, this.p);
        }
    }

    private View header(String str, String str2) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        TextView text = text(str.toUpperCase(SocialViews.RU), 11.5f, -1186094, true);
        text.setLetterSpacing(0.2f);
        linearLayout.addView(text);
        if (str2 != null) {
            TextView text2 = text(str2.toUpperCase(SocialViews.RU), 11.5f, -1006284, true);
            text2.setLetterSpacing(0.14f);
            linearLayout.addView(text2, lpLeft(8));
        }
        View view = new View(this.ctx);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-2131712716, 15770932}));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, px(1.0f), 1.0f);
        layoutParams.leftMargin = px(10.0f);
        linearLayout.addView(view, layoutParams);
        linearLayout.setPadding(0, px(4.0f), 0, px(4.0f));
        return linearLayout;
    }

    private TextView chip(String str, boolean z, final Runnable runnable) {
        TextView text = text(str, 11.0f, z ? -15068666 : -7567756, true);
        text.setPadding(px(11.0f), px(4.0f), px(11.0f), px(5.0f));
        text.setGravity(17);
        text.setSingleLine(true);
        restyleChip(text, z);
        if (runnable != null) {
            text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda116
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    runnable.run();
                }
            });
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.rightMargin = px(5.0f);
        text.setLayoutParams(layoutParams);
        return text;
    }

    private void restyleChip(TextView textView, boolean z) {
        GradientDrawable gradientDrawable = z ? new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-609974, -3570917}) : new GradientDrawable();
        gradientDrawable.setCornerRadius(px(12.0f));
        if (!z) {
            gradientDrawable.setColor(1291845632);
            gradientDrawable.setStroke(px(1.0f), 536870911);
        }
        textView.setBackground(gradientDrawable);
        textView.setTextColor(z ? -15068666 : -7567756);
    }

    private EditText field(String str, String str2, int i, boolean z) {
        EditText editText = new EditText(this.ctx);
        editText.setHint(str);
        editText.setText(str2);
        editText.setHintTextColor(-9541030);
        editText.setTextColor(-1186094);
        editText.setTextSize(2, z ? 17.0f : 13.5f);
        editText.setTypeface(z ? SocialArt.COND : SocialArt.COND_REG);
        editText.setSingleLine(true);
        editText.setImeOptions(TAB_CONTRACTS);
        editText.setFilters(new InputFilter[]{new InputFilter.LengthFilter(i)});
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-15987702);
        gradientDrawable.setStroke(Math.max(1, px(1.0f)), 1441324224);
        gradientDrawable.setCornerRadius(px(6.0f));
        editText.setBackground(gradientDrawable);
        editText.setPadding(px(16.0f), 0, px(16.0f), 0);
        editText.setGravity(16);
        return editText;
    }

    private ScrollView scroll(View view) {
        SocialViews.Scroll scroll = new SocialViews.Scroll(this.ctx);
        scroll.setVerticalScrollBarEnabled(false);
        scroll.setVerticalFadingEdgeEnabled(false);
        scroll.setClipToPadding(false);
        scroll.setPadding(0, 0, px(8.0f), px(12.0f));
        scroll.addView(view, new ViewGroup.LayoutParams(-1, -2));
        return scroll;
    }

    private View emptyState(String str, String str2, String str3, String str4, final Runnable runnable) {
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.addView(new SocialViews.Scene(this.ctx, str), new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(8388691);
        linearLayout.setPadding(px(18.0f), px(12.0f), px(18.0f), px(14.0f));
        TextView text = text(str2.toUpperCase(SocialViews.RU), 19.0f, -1186094, true);
        text.setLetterSpacing(0.08f);
        text.setShadowLayer(px(8.0f), 0.0f, px(1.0f), -436207616);
        linearLayout.addView(text);
        TextView text2 = text(str3, 12.5f, -2568008, false);
        text2.setShadowLayer(px(6.0f), 0.0f, px(1.0f), -436207616);
        text2.setMaxWidth(px(440.0f));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.topMargin = px(3.0f);
        linearLayout.addView(text2, layoutParams);
        if (str4 != null && runnable != null) {
            SocialViews.Plate plate = new SocialViews.Plate(this.ctx, str4, true);
            plate.textDp = 14.0f;
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda195
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    runnable.run();
                }
            });
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(px(240.0f), px(44.0f));
            layoutParams2.topMargin = px(10.0f);
            linearLayout.addView(plate, layoutParams2);
        }
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        return frameLayout;
    }

    private View empty(String str) {
        TextView text = text(str, 12.5f, -7567756, false);
        text.setPadding(0, px(6.0f), 0, px(10.0f));
        return text;
    }

    private void pressable(View view) {
        view.setClickable(true);
        view.setOnTouchListener(new View.OnTouchListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda160
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view2, MotionEvent motionEvent) {
                return SocialPage.lambda$pressable$488(view2, motionEvent);
            }
        });
    }

    static /* synthetic */ boolean lambda$pressable$488(View view, MotionEvent motionEvent) {
        if (motionEvent.getAction() == 0) {
            view.animate().scaleX(0.975f).scaleY(0.975f).setDuration(70L).start();
            return false;
        }
        if (motionEvent.getAction() != 1 && motionEvent.getAction() != 3) {
            return false;
        }
        view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(160L).start();
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public TextView fitLine(final TextView textView, float f) {
        textView.setSingleLine(true);
        textView.setMaxLines(1);
        textView.setEllipsize(TextUtils.TruncateAt.END);
        final float textSize = textView.getTextSize();
        final float applyDimension = TypedValue.applyDimension(2, f, this.ctx.getResources().getDisplayMetrics());
        final Runnable runnable = new Runnable() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda150
            @Override // java.lang.Runnable
            public final void run() {
                SocialPage.lambda$fitLine$489(textView, textSize, applyDimension);
            }
        };
        textView.addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: ru.stalker.ts.SocialPage$$ExternalSyntheticLambda151
            @Override // android.view.View.OnLayoutChangeListener
            public final void onLayoutChange(View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
                SocialPage.lambda$fitLine$490(runnable, view, i, i2, i3, i4, i5, i6, i7, i8);
            }
        });
        return textView;
    }

    static /* synthetic */ void lambda$fitLine$489(TextView textView, float f, float f2) {
        int width = (textView.getWidth() - textView.getPaddingLeft()) - textView.getPaddingRight();
        if (width <= 0) {
            return;
        }
        TextPaint textPaint = new TextPaint(textView.getPaint());
        textPaint.setTextSize(f);
        CharSequence text = textView.getText();
        while (f > f2 && textPaint.measureText(text, 0, text.length()) > width) {
            f = Math.max(f2, f * 0.94f);
            textPaint.setTextSize(f);
        }
        if (Math.abs(f - textView.getTextSize()) > 0.5f) {
            textView.setTextSize(0, f);
        }
    }

    static /* synthetic */ void lambda$fitLine$490(Runnable runnable, View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
        if (i3 - i != i7 - i5) {
            view.post(runnable);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public TextView text(String str, float f, int i, boolean z) {
        TextView textView = new TextView(this.ctx);
        textView.setText(str);
        textView.setTextSize(2, f);
        textView.setTextColor(i);
        textView.setTypeface(z ? SocialArt.COND : SocialArt.COND_REG);
        textView.setIncludeFontPadding(false);
        return textView;
    }

    private LinearLayout.LayoutParams rowLp() {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(54.0f));
        layoutParams.bottomMargin = px(4.0f);
        return layoutParams;
    }

    private LinearLayout.LayoutParams gridLp() {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(0, px(5.0f), 0, px(10.0f));
        return layoutParams;
    }

    private LinearLayout.LayoutParams plateLp(int i) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(46.0f));
        layoutParams.topMargin = px(i);
        return layoutParams;
    }

    private LinearLayout.LayoutParams sealLp(int i) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(70.0f), px(70.0f));
        layoutParams.leftMargin = px(i);
        return layoutParams;
    }

    private LinearLayout.LayoutParams lpLeft(int i) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = px(i);
        return layoutParams;
    }

    private LinearLayout.LayoutParams lpLeftSized(int i, int i2, int i3) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(i2), px(i3));
        layoutParams.leftMargin = px(i);
        return layoutParams;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int px(float f) {
        return Math.round(SocialArt.dp(this.ctx, f));
    }

    static int mix(int i, int i2, float f) {
        int i3 = (i >> 16) & 255;
        int i4 = (i >> 8) & 255;
        return Math.round((i & 255) + (((i2 & 255) - r5) * f)) | (Math.round(i3 + ((((i2 >> 16) & 255) - i3) * f)) << 16) | (-16777216) | (Math.round(i4 + ((((i2 >> 8) & 255) - i4) * f)) << 8);
    }

    static String ago(long j) {
        String str;
        long max = Math.max(0L, j / 60000);
        if (max < 1) {
            return "только что";
        }
        if (max < 60) {
            return max + " мин";
        }
        long j2 = max / 60;
        if (j2 >= 24) {
            long j3 = j2 / 24;
            return j3 + " " + ShopPage.plural(j3, "день", "дня", "дней");
        }
        long j4 = max % 60;
        if (j4 <= 0 || j2 >= 5) {
            str = "";
        } else {
            str = " " + j4 + " мин";
        }
        return j2 + " ч" + str;
    }

    static String date(long j) {
        if (j <= 0) {
            return "—";
        }
        return new SimpleDateFormat("d MMMM yyyy", SocialViews.RU).format(new Date(j));
    }

    static String statusLine(JSONObject jSONObject) {
        String str;
        JSONObject optJSONObject = jSONObject.optJSONObject("online");
        if (optJSONObject != null) {
            long optLong = optJSONObject.optLong("since", 0L);
            if (optLong > 0) {
                str = " · " + ago(System.currentTimeMillis() - optLong);
            } else {
                str = "";
            }
            if ("game".equals(optJSONObject.optString("state"))) {
                String optString = optJSONObject.isNull("levelName") ? null : optJSONObject.optString("levelName", null);
                if (optString == null) {
                    optString = "в игре";
                }
                return optString + str;
            }
            return "в лаунчере" + str;
        }
        long optLong2 = jSONObject.optLong("lastSeen", 0L);
        if (optLong2 <= 0) {
            return "давно не заходил";
        }
        return "был " + ago(System.currentTimeMillis() - optLong2) + " назад";
    }

    static final class Watcher implements TextWatcher {
        final Runnable r;

        @Override // android.text.TextWatcher
        public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        }

        Watcher(Runnable runnable) {
            this.r = runnable;
        }

        @Override // android.text.TextWatcher
        public void afterTextChanged(Editable editable) {
            this.r.run();
        }
    }
}
